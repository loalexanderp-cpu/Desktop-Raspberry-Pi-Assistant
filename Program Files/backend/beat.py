"""Supervise isolated audio capture; native failures cannot kill the UI."""
import json
import sys
from pathlib import Path
from PySide6.QtCore import QObject, Signal, Slot, Property, QProcess, QTimer

class BeatDetector(QObject):
    beat = Signal()
    glowChanged = Signal()
    statusChanged = Signal()

    def __init__(self):
        super().__init__()
        self._status, self._level, self._count, self._bpm = ('Off', 0.0, 0, 0)
        self._enabled = False
        self._glow = self._drop = 0.0
        self._offset = 0
        self._buffer = b''
        self.process = QProcess(self)
        self.process.readyReadStandardOutput.connect(self._read)
        self.process.readyReadStandardError.connect(lambda: self.process.readAllStandardError())
        self.process.finished.connect(self._finished)
        self.process.errorOccurred.connect(self._error)

    @Property(str, notify=statusChanged)
    def status(self):
        return self._status

    @Property(float, notify=statusChanged)
    def level(self):
        return self._level

    @Property(int, notify=statusChanged)
    def count(self):
        return self._count

    @Property(int, notify=statusChanged)
    def bpm(self):
        return self._bpm

    @Property(float, notify=glowChanged)
    def glow(self):
        return self._glow

    @Property(float, notify=glowChanged)
    def drop(self):
        return self._drop

    def _read(self):
        self._buffer += bytes(self.process.readAllStandardOutput())
        while b'\n' in self._buffer:
            line, self._buffer = self._buffer.split(b'\n', 1)
            try:
                data = json.loads(line)
            except ValueError:
                continue
            if not self._enabled:
                continue
            if 'glow' in data:
                self._glow = max(0.0, min(1.0, float(data['glow'])))
                self._drop = max(0.0, min(1.0, float(data.get('drop', 0))))
                self.glowChanged.emit()
                continue
            self._status = data.get('status', self._status)
            self._level = data.get('level', self._level)
            self._bpm = data.get('bpm', self._bpm)
            if data.get('beat'):
                self._count += 1
                self.beat.emit()
            self.statusChanged.emit()

    def _finished(self, code, status):
        self._read()
        self._level = 0.0
        self._glow = self._drop = 0.0
        self.glowChanged.emit()
        if self._enabled:
            self._status += f' | Capture stopped ({code}). Retry available.'
        else:
            self._status = 'Off'
        self.statusChanged.emit()

    def _error(self, error):
        if self._enabled:
            self._status = 'Capture process error: ' + self.process.errorString()
            self.statusChanged.emit()

    @Slot(bool)
    def setEnabled(self, enabled):
        enabled = bool(enabled)
        if enabled == self._enabled:
            return
        self._enabled = enabled
        if not enabled:
            if self.process.state() != QProcess.NotRunning:
                self.process.kill()
                self.process.waitForFinished(1000)
            self._status, self._level = ('Off', 0.0)
            self._glow = self._drop = 0.0
            self.glowChanged.emit()
            self.statusChanged.emit()
        else:
            self._start()

    def _start(self):
        if not self._enabled or self.process.state() != QProcess.NotRunning:
            return
        self._buffer = b''
        self._status, self._level, self._count, self._bpm = ('Starting WASAPI capture', 0.0, 0, 0)
        self.statusChanged.emit()
        self.process.start(sys.executable, ['-u', str(Path(__file__).with_name('beat_worker.py')), str(self._offset)])

    @Slot(int)
    def setOffset(self, value):
        value = max(-150, min(150, value))
        if value != self._offset:
            self._offset = value
            self.retry()

    @Slot()
    def retry(self):
        if self._enabled:
            self.setEnabled(False)
            self.setEnabled(True)
