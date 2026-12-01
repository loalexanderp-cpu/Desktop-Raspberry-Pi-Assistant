"""Register Qt's DLL directory before importing PySide6 on Windows."""
import importlib.util
import os
import sys


def configure_qt():
    if sys.platform != "win32":
        return None
    spec = importlib.util.find_spec("PySide6")
    if spec and spec.origin:
        qt_path = os.path.dirname(spec.origin)
        os.environ["PATH"] = qt_path + os.pathsep + os.environ.get("PATH", "")
        return os.add_dll_directory(qt_path)
    return None
