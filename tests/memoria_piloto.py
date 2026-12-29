"""Linux. Rodar da raiz com GODOT=/caminho/godot python3 tests/memoria_piloto.py."""
import os
from pathlib import Path
import subprocess
import tempfile
import time


def measure(profile: str, root: Path) -> None:
    args = [os.environ.get("GODOT", "godot"), "--headless", "--fixed-fps", "30",
            "--script", "tests/patrulha_jogavel.gd", "--", str(root), "qa", profile]
    env = dict(os.environ, XDG_DATA_HOME=str(root / "user"))
    start = time.monotonic()
    log = root / "output.txt"
    with log.open("w") as output:
        proc = subprocess.Popen(args, env=env, stdout=output, stderr=subprocess.STDOUT)
        _, status, usage = os.wait4(proc.pid, 0)
        proc.returncode = os.waitstatus_to_exitcode(status)
    text = log.read_text()
    if proc.returncode or "ERROR" in text or "leaked" in text or "Fusível true" not in text:
        raise RuntimeError(text[-1200:])
    print(profile, "RSS KiB", usage.ru_maxrss, "CPU s", round(usage.ru_utime + usage.ru_stime, 2),
          "real s", round(time.monotonic() - start, 2), flush=True)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="deadcase-perfil-") as folder:
        for mode in ("base", "elenco", "elenco", "base"):
            measure(mode, Path(folder))
