import subprocess
import sys


def test_help_smoke() -> None:
    subprocess.run(
        [sys.executable, "-m", "src.tool", "--help"],
        check=True,
        cwd=".",
        capture_output=True,
        text=True,
    )
