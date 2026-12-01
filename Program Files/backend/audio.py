"""Alarm sounds and the monotonic clock used by the stopwatch."""
import time
from pathlib import Path
from PySide6.QtCore import QObject, Slot, QUrl
from PySide6.QtMultimedia import QSoundEffect

SOUNDS = Path(__file__).resolve().parents[1] / "assets" / "sounds"


class Audio(QObject):
    def __init__(self):
        super().__init__()
        self.effect = QSoundEffect()

    @Slot(result=float)
    def monotonicMs(self):
        return time.monotonic() * 1000

    @Slot(str)
    def play(self, name):
        self.effect.stop()
        self.effect.setSource(QUrl.fromLocalFile(str(SOUNDS / (name + ".wav"))))
        self.effect.setLoopCount(3)
        self.effect.play()

    @Slot()
    def stop(self):
        self.effect.stop()
