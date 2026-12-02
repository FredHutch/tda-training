"""Smoke-test the formatter and Zola together without changing source files."""

import os
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent.parent
WRAPPER = ROOT / "scripts" / "djlint-format.sh"


def format_html(source, cwd):
    return subprocess.run(
        ["bash", str(WRAPPER)],
        input=source,
        capture_output=True,
        cwd=cwd,
        check=True,
    ).stdout


def main():
    subprocess.run(
        ["bash", "-n", "install-formatting.sh", "setup-zed-formatting.sh", str(WRAPPER)],
        cwd=ROOT,
        check=True,
    )
    subprocess.run(["uv", "lock", "--check"], cwd=ROOT, check=True)
    subprocess.run(
        ["zola", "check", "--drafts", "--skip-external-links"], cwd=ROOT, check=True
    )

    # A working directory with spaces also checks editor invocation outside root.
    with tempfile.TemporaryDirectory(prefix="tda tooling ") as temporary:
        site = Path(temporary)
        formatted = format_html(b"<div><p>{{ variable }}</p></div>\n", site)
        expected = b"<div>\n  <p>{{ variable }}</p>\n</div>"
        if formatted.strip() != expected:
            raise RuntimeError(f"Unexpected formatter output: {formatted!r}")
        if format_html(formatted, site) != formatted:
            raise RuntimeError("Formatting is not idempotent")

        for name in ("content", "data", "sass", "static", "templates"):
            shutil.copytree(ROOT / name, site / name)
        shutil.copy2(ROOT / "config.toml", site / "config.toml")

        # Exercise actual component syntax, not just a generic HTML fixture.
        for original in sorted((ROOT / "templates").rglob("*.html")):
            (site / original.relative_to(ROOT)).write_bytes(
                format_html(original.read_bytes(), site)
            )
        subprocess.run(["zola", "--root", str(site), "build"], check=True)

        # Tool failures must reach the editor, not return unformatted HTML.
        tools = site / "bin"
        tools.mkdir()
        fake_uv = tools / "uv"
        fake_uv.write_text("#!/bin/sh\nexit 42\n")
        fake_uv.chmod(0o755)
        result = subprocess.run(
            ["bash", str(WRAPPER)],
            input=b"<p>test</p>",
            capture_output=True,
            env={**os.environ, "PATH": f"{tools}{os.pathsep}{os.environ['PATH']}"},
        )
        if result.returncode != 42 or result.stdout:
            raise RuntimeError("The formatter wrapper swallowed a tool failure")

    print("Tooling checks passed, including a build of all formatted templates.")


if __name__ == "__main__":
    main()
