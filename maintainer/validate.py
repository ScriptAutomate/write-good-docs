#!/usr/bin/env python3
"""Validate the skill with skill-validator, accepting only known warnings.

Usage: maintainer/validate.py

Runs `skill-validator check` (on PATH) with this repository's flags and
prints its report. Exits 0 when the only warnings are the expected
ones (README.md, CONTRIBUTING.md and LICENSE sit in the skill folder
because the repository root is the skill folder), and 1 otherwise.

skill-validator fails when the folder name doesn't match the skill's
`name`, so this script validates through a temporary symlink named
`write-good-docs`. Any clone or checkout folder name works.
"""
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

SKILL_NAME = "write-good-docs"
SKILL_ROOT = Path(__file__).resolve().parent.parent
FLAGS = [
    "--allow-extra-frontmatter",
    "--skip-orphans",
    "--allow-nested-paths=references",
    "--allow-dirs=evals,maintainer",
    "--exclude-token-paths=evals,maintainer",
]
# Files skill-validator warns about that this repository keeps on purpose.
EXPECTED_WARNING_FILES = {"README.md", "CONTRIBUTING.md", "LICENSE"}


def main():
    validator = shutil.which("skill-validator")
    if validator is None:
        sys.exit("error: skill-validator is not on PATH; see CONTRIBUTING.md")

    with tempfile.TemporaryDirectory() as tmp:
        link = Path(tmp) / SKILL_NAME
        link.symlink_to(SKILL_ROOT, target_is_directory=True)
        cmd = [validator, "check", *FLAGS]
        subprocess.run([*cmd, str(link)], check=False)
        out = subprocess.run([*cmd, "-o", "json", str(link)],
                             capture_output=True, text=True, check=False)

    try:
        report = json.loads(out.stdout)
    except json.JSONDecodeError:
        sys.exit(f"error: skill-validator gave no JSON report:\n{out.stderr}")

    unexpected = [r for r in report.get("results", [])
                  if r.get("level") == "error"
                  or (r.get("level") == "warning"
                      and r.get("file") not in EXPECTED_WARNING_FILES)]
    if unexpected:
        print("\nunexpected findings:", file=sys.stderr)
        for r in unexpected:
            print(f"  {r['level']}: {r.get('file', '')}: {r['message']}", file=sys.stderr)
        sys.exit(1)
    print(f"\nok: only the expected warnings ({', '.join(sorted(EXPECTED_WARNING_FILES))})")


if __name__ == "__main__":
    main()
