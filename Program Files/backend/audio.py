"""Alarm sounds and the monotonic clock used by the stopwatch."""
import time
from pathlib import Path
from PySide6.QtCore import QObject, Slot, QUrl, Property, Signal, QSettings
from PySide6.QtMultimedia import QSoundEffect, QMediaDevices
SOUNDS = Path(__file__).resolve().parents[1] / 'assets' / 'sounds'

class Audio(QObject):
    changed = Signal()

    def __init__(self):
        super().__init__()
        self.effect = QSoundEffect()
        self.settings = QSettings()
        self.media = QMediaDevices(self)
        self.media.audioOutputsChanged.connect(self.refresh)
        self.selected = str(self.settings.value('audio/output', ''))
        self.effect.setVolume(float(self.settings.value('audio/volume', 0.8)))
        self.refresh()

    def refresh(self):
        self.outputs = QMediaDevices.audioOutputs()
        device = next((d for d in self.outputs if bytes(d.id()).hex() == self.selected), QMediaDevices.defaultAudioOutput())
        self.effect.setAudioDevice(device)
        self.changed.emit()

    @Property('QVariantList', notify=changed)
    def devices(self):
        return [{'id': '', 'name': 'System default'}] + [{'id': bytes(d.id()).hex(), 'name': d.description()} for d in self.outputs]

    @Property(int, notify=changed)
    def deviceIndex(self):
        return next((i for i, d in enumerate(self.devices) if d['id'] == self.selected), 0)

    @Property(int, notify=changed)
    def volume(self):
        return round(self.effect.volume() * 100)

    @Slot(int)
    def selectDevice(self, index):
        if 0 <= index < len(self.devices):
            self.selected = self.devices[index]['id']
            self.settings.setValue('audio/output', self.selected)
            self.refresh()

    @Slot(int)
    def setVolume(self, value):
        self.effect.setVolume(max(0, min(100, value)) / 100)
        self.settings.setValue('audio/volume', self.effect.volume())
        self.changed.emit()

    @Slot(result=float)
    def monotonicMs(self):
        return time.monotonic() * 1000

    @Slot(str)
    def play(self, name):
        self.effect.stop()
        self.effect.setSource(QUrl.fromLocalFile(str(SOUNDS / (name + '.wav'))))
        self.effect.setLoopCount(3)
        self.effect.play()

    @Slot()
    def stop(self):
        self.effect.stop()
