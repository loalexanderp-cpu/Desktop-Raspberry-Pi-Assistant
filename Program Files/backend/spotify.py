"""Spotify Web API bridge exposed to QML."""
import time
import json
import threading
from .lyrics import get_lyrics
from pathlib import Path
from PySide6.QtCore import QObject, Signal, Slot, Property, QTimer

class Spotify(QObject):
    """Manage authorization, polling and playback commands off the UI thread."""
    changed = Signal()
    received = Signal(object)
    visualsChanged = Signal()
    visualsReceived = Signal(object)

    def __init__(self):
        super().__init__()
        self._state = {'status': 'Demo mode', 'live': False}
        self._visuals = {}
        self.visuals_cache = {}
        self.visuals_pending = set()
        self.visualsReceived.connect(self.apply_visuals)
        self.busy = False
        self.control_error = ''
        self.pending = None
        self.command_active = False
        self.client = None
        self.lyrics_cache = {}
        self.received.connect(self.apply)
        self.timer = QTimer(self)
        self.timer.timeout.connect(self.poll)
        self.timer.start(2000)
        self.config_path = Path.home() / '.flow-spotify-config.json'
        self.retry_at = 0
        self.auto_enabled = False
        self.saved_id = ''
        QTimer.singleShot(0, self.restoreAccount)

    @Property('QVariantMap', notify=changed)
    def state(self):
        return self._state

    @Property('QVariantMap', notify=visualsChanged)
    def visuals(self):
        return self._visuals

    @Slot(str, str, bool, bool)
    def loadVisuals(self, track, art, palette_enabled, beat_enabled):
        key = (track, art, palette_enabled, beat_enabled)
        self.visuals_key = key
        if key in self.visuals_cache:
            self._visuals = self.visuals_cache[key]
            self.visualsChanged.emit()
            return
        self._visuals = {'track': track, 'status': 'Loading' if track else 'No track'}
        self.visualsChanged.emit()
        if not track or not (palette_enabled or beat_enabled) or key in self.visuals_pending:
            return
        self.visuals_pending.add(key)
        client = self.client

        def worker():
            result = {'track': track, 'palette': [], 'beats': [], 'status': 'Unavailable'}
            if palette_enabled and art:
                try:
                    from .visuals import album_palette
                    result['palette'] = album_palette(art)
                except Exception:
                    pass
            if beat_enabled and client:
                try:
                    analysis = client.audio_analysis(track)
                    result['beats'] = [round(b['start'] * 1000) for b in analysis.get('beats', [])]
                    result['status'] = 'Synced beats' if result['beats'] else 'Beat data unavailable'
                except Exception:
                    result['status'] = 'Beat data unavailable; use manual tempo'
            self.visualsReceived.emit((key, result))
        threading.Thread(target=worker, daemon=True).start()

    def apply_visuals(self, payload):
        key, result = payload
        self.visuals_pending.discard(key)
        if len(self.visuals_cache) >= 64:
            self.visuals_cache.clear()
        self.visuals_cache[key] = result
        if getattr(self, 'visuals_key', None) == key:
            self._visuals = result
            self.visualsChanged.emit()

    def apply(self, data):
        self.busy = False
        self.command_active = False
        self._state = data
        self.changed.emit()
        if self.pending and self.client:
            action, value = self.pending
            self.pending = None
            self.command(action, value)

    def run(self, fn):
        if self.busy:
            return
        self.busy = True

        def worker():
            try:
                result = fn()
            except Exception as e:
                result = {**self._state, 'status': str(e)[:180], 'commandPending': False}
            self.received.emit(result)
        threading.Thread(target=worker, daemon=True).start()

    def save_config(self):
        tmp = self.config_path.with_suffix('.tmp')
        tmp.write_text(json.dumps({'client_id': self.saved_id, 'auto_connect': self.auto_enabled}), encoding='utf-8')
        tmp.replace(self.config_path)

    def restoreAccount(self):
        try:
            config = json.loads(self.config_path.read_text(encoding='utf-8'))
            self.saved_id = config.get('client_id', '')
            self.auto_enabled = bool(config.get('auto_connect'))
        except (OSError, ValueError):
            return
        if self.auto_enabled and self.saved_id:
            self.start_connection(self.saved_id, False)

    @Slot(str)
    def connectAccount(self, client_id):
        if self.busy:
            return
        self.start_connection(client_id.strip(), True)

    def start_connection(self, client_id, interactive):

        def work():
            import spotipy
            from spotipy.oauth2 import SpotifyPKCE
            if not client_id:
                raise ValueError('Enter your Spotify application client ID')
            cache = Path.home() / '.flow-spotify-token'
            auth = SpotifyPKCE(client_id=client_id, redirect_uri='http://127.0.0.1:8888/callback', scope='user-read-playback-state user-modify-playback-state user-read-currently-playing', cache_path=str(cache))
            if not interactive:
                token = auth.cache_handler.get_cached_token()
                if not token or not token.get('refresh_token'):
                    self.auto_enabled = False
                    self.save_config()
                    return {'live': False, 'status': 'Connect Spotify to authorize again'}
                try:
                    valid = auth.validate_token(token)
                except Exception as e:
                    if getattr(e, 'error', None) in ('invalid_grant', 'invalid_client'):
                        self.auto_enabled = False
                        self.save_config()
                        return {'live': False, 'status': 'Spotify authorization expired; reconnect manually'}
                    raise
                if not valid:
                    self.auto_enabled = False
                    self.save_config()
                    return {'live': False, 'status': 'Spotify authorization expired; reconnect manually'}
            self.client = spotipy.Spotify(auth_manager=auth, requests_timeout=8, retries=0)
            try:
                result = self.read()
            except Exception:
                self.client = None
                raise
            self.saved_id = client_id
            self.auto_enabled = True
            self.save_config()
            return result
        self.retry_at = time.monotonic() + 15
        self.run(work)

    @Slot()
    def disconnectAccount(self):
        if self.busy:
            return
        self.auto_enabled = False
        self.save_config()
        self.client = None
        self.apply({'status': 'Demo mode', 'live': False})

    def poll(self):
        if self.client:
            self.run(self.read)
        elif self.auto_enabled and self.saved_id and (not self.busy) and (time.monotonic() >= self.retry_at):
            self.start_connection(self.saved_id, False)

    def read(self):
        p = self.client.current_playback() or {}
        item = p.get('item') or {}
        album = item.get('album') or {}
        artists = ', '.join((a['name'] for a in item.get('artists', [])))
        title = item.get('name', 'No active track')
        key = item.get('id')
        lines = []
        lyrics_status = 'No synchronized lyrics available'
        if key:
            lines, lyrics_status = get_lyrics(self.lyrics_cache, key, title, artists, album.get('name', ''), item.get('duration_ms', 0))
        return {'live': True, 'status': 'Connected' if item else 'Start playback in Spotify', 'title': title, 'explicit': bool(item.get('explicit')), 'artist': artists, 'playing': bool(p.get('is_playing')), 'position': p.get('progress_ms') or 0, 'duration': item.get('duration_ms') or 1, 'art': (album.get('images') or [{}])[0].get('url', ''), 'lines': lines, 'lyricsStatus': lyrics_status, 'trackId': key or '', 'deviceId': (p.get('device') or {}).get('id'), 'deviceName': (p.get('device') or {}).get('name', ''), 'volume': (p.get('device') or {}).get('volume_percent'), 'supportsVolume': bool((p.get('device') or {}).get('supports_volume')), 'devices': self._state.get('devices', []), 'restricted': bool((p.get('device') or {}).get('is_restricted')), 'disallows': (p.get('actions') or {}).get('disallows') or {}, 'controlError': self.control_error}

    @Slot()
    def refreshDevices(self):
        if self.client and (not self.busy):

            def work():
                return {**self.read(), 'devices': self.client.devices().get('devices', [])}
            self.run(work)

    @Slot(str)
    def transferDevice(self, device_id):
        if self.client and (not self.busy) and device_id:

            def work():
                self.client.transfer_playback(device_id, force_play=False)
                time.sleep(0.5)
                return self.read()
            self.run(work)

    @Slot(str, int)
    def command(self, action, value):
        if not self.client:
            return
        if self.command_active or self.pending:
            return
        if self.busy:
            self.pending = (action, value)
            self._state = {**self._state, 'commandPending': True}
            self.changed.emit()
            return
        self.command_active = True
        self._state = {**self._state, 'commandPending': True}
        self.changed.emit()

        def work():
            state = self._state
            device = state.get('deviceId')
            restriction = {'toggle': 'pausing' if state.get('playing') else 'resuming', 'next': 'skipping_next', 'previous': 'skipping_prev', 'seek': 'seeking'}.get(action)
            try:
                if state.get('restricted') or state.get('disallows', {}).get(restriction):
                    raise ValueError('Spotify restricts this action on the active device')
                if not device:
                    raise ValueError('Start music on a Spotify device first')
                if action == 'toggle':
                    (self.client.pause_playback if state.get('playing') else self.client.start_playback)(device_id=device)
                elif action == 'next':
                    self.client.next_track(device_id=device)
                elif action == 'previous':
                    self.client.previous_track(device_id=device)
                elif action == 'seek':
                    self.client.seek_track(value, device_id=device)
                elif action == 'volume':
                    self.client.volume(max(0, min(100, value)), device_id=device)
                self.control_error = ''
            except Exception as e:
                self.control_error = 'Spotify denied control (403): check Premium and active device' if getattr(e, 'http_status', None) == 403 else str(e)[:160]
                return {**state, 'controlError': self.control_error, 'commandPending': False}
            expected = not state.get('playing') if action == 'toggle' else None
            for delay in (0.25, 0.35, 0.6):
                time.sleep(delay)
                result = self.read()
                if action == 'toggle' and result.get('playing') == expected:
                    break
                if action in ('next', 'previous') and result.get('trackId') != state.get('trackId'):
                    break
                if action == 'seek' and abs(result.get('position', 0) - value) < 2000:
                    break
            return result
        self.run(work)
