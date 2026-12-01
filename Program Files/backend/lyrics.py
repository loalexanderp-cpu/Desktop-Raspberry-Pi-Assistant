"""Retrieve and cache line-synchronized LRC lyrics."""
import json
import time
import urllib.request
import urllib.parse
from pathlib import Path


def get_lyrics(cache, key, title, artists, album, duration):
    import re
    path = Path(__file__).resolve().parents[1] / 'lyrics' / (key + '.lrc')
    cached = cache.get(key)
    if cached and time.monotonic() - cached[0] < 300:
        return cached[1:]
    text = ''
    status = 'No synchronized lyrics available'
    try:
        if path.exists():
            text = path.read_text(encoding='utf-8-sig')
        else:
            params = urllib.parse.urlencode({'track_name': title, 'artist_name': artists.split(', ')[0], 'album_name': album, 'duration': round(duration / 1000)})
            req = urllib.request.Request('https://lrclib.net/api/get?' + params, headers={'User-Agent': 'FlowDisplay/5.1'})
            with urllib.request.urlopen(req, timeout=4) as response:
                text = json.load(response).get('syncedLyrics') or ''
            if text:
                path.parent.mkdir(exist_ok=True)
                path.write_text(text, encoding='utf-8')
    except Exception as exc:
        status = 'No synchronized lyrics available' if getattr(exc, 'code', None) == 404 else 'Lyrics lookup unavailable; will retry'
    lines = []
    for line in text.splitlines():
        for m in re.finditer('\\[(\\d+):(\\d+(?:\\.\\d+)?)\\]', line):
            lines.append({'at': int((int(m[1]) * 60 + float(m[2])) * 1000), 'text': re.sub('\\[[^]]*\\]', '', line).strip()})
    lines.sort(key=lambda x: x['at'])
    cache[key] = (time.monotonic(), lines, status)
    return (lines, status)
