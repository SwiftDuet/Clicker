#!/usr/bin/env python3
"""Generates the JavaScript of the windows with sd-cli generate, and runs the debug build, which has no bundle."""

import subprocess
import sys
from pathlib import Path

root = Path(__file__).resolve().parent.parent

for command in (
    ["swift", "run", "sd-cli", "generate", "Sources/Clicker", "-e", "js"],
    ["swift", "run", "Clicker"],
):
    if subprocess.run(command, cwd=root).returncode != 0:
        sys.exit(1)
