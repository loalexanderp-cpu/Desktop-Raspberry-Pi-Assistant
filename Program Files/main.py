"""Start Flow and expose Python services to the QML interface."""
import sys
from pathlib import Path
from backend.windows import configure_qt

# Keep the handle alive for the lifetime of the application.
_qt_dll_handle = configure_qt()

from PySide6.QtCore import QCoreApplication
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
from backend.audio import Audio
from backend.spotify import Spotify


def main():
    app = QGuiApplication(sys.argv)
    QCoreApplication.setOrganizationName("Flow")
    QCoreApplication.setApplicationName("FlowDisplay")
    engine = QQmlApplicationEngine()
    audio = Audio()
    spotify = Spotify()
    engine.rootContext().setContextProperty("audio", audio)
    engine.rootContext().setContextProperty("spotify", spotify)
    engine.load(str(Path(__file__).with_name("ui") / "Main.qml"))
    if not engine.rootObjects():
        return 1
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
