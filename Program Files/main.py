"""Start Flow and expose Python services to the QML interface."""
import sys
import os
os.environ.setdefault('QT_QUICK_CONTROLS_STYLE', 'Basic')
from pathlib import Path
from backend.windows import configure_qt
_qt_dll_handle = configure_qt()
from PySide6.QtCore import QCoreApplication
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
from backend.audio import Audio
from backend.spotify import Spotify
from backend.beat import BeatDetector
from backend.karaoke import Karaoke

def ensure_alarm_sounds():
    sound_dir = Path(__file__).parent / "assets" / "sounds"
    sound_names = ("Chime", "Soft", "Pulse", "Aurora", "Daybreak", "Rainlight", "Orbit")
    if any(not (sound_dir / f"{name}.wav").exists() for name in sound_names):
        import tools.generate_sounds


def main():
    ensure_alarm_sounds()
    app = QGuiApplication(sys.argv)
    QCoreApplication.setOrganizationName('Flow')
    QCoreApplication.setApplicationName('FlowDisplay')
    engine = QQmlApplicationEngine()
    karaoke = Karaoke()
    engine.rootContext().setContextProperty('karaokeHelper', karaoke)
    audio = Audio()
    spotify = Spotify()
    beat_detector = BeatDetector()
    app.aboutToQuit.connect(lambda: beat_detector.setEnabled(False))
    engine.rootContext().setContextProperty('audio', audio)
    engine.rootContext().setContextProperty('beatDetector', beat_detector)
    engine.rootContext().setContextProperty('spotify', spotify)
    engine.load(str(Path(__file__).with_name('ui') / 'Main.qml'))
    if not engine.rootObjects():
        return 1
    return app.exec()
if __name__ == '__main__':
    sys.exit(main())
