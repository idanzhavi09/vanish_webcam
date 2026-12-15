"""Test-only shim: lets ``from local_app.X import Y`` resolve against this
flat repo layout (no ``local_app`` subpackage exists on disk). Not used by
the app itself or by the Windows build/launchers — pytest only.
"""
import pathlib
import sys
import types

_ROOT = pathlib.Path(__file__).resolve().parent
if "local_app" not in sys.modules:
    _pkg = types.ModuleType("local_app")
    _pkg.__path__ = [str(_ROOT)]
    sys.modules["local_app"] = _pkg
if str(_ROOT) not in sys.path:
    sys.path.insert(0, str(_ROOT))
