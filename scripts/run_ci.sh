#!/usr/bin/env bash
set -euo pipefail

if command -v python >/dev/null 2>&1 && python -V >/dev/null 2>&1; then
  PYTHON_BIN="python"
elif [ -x /usr/bin/python3 ] && /usr/bin/python3 -V >/dev/null 2>&1; then
  PYTHON_BIN="/usr/bin/python3"
elif [ -x /Library/Developer/CommandLineTools/usr/bin/python3 ] \
  && /Library/Developer/CommandLineTools/usr/bin/python3 -V >/dev/null 2>&1; then
  PYTHON_BIN="/Library/Developer/CommandLineTools/usr/bin/python3"
elif command -v python3 >/dev/null 2>&1 && python3 -V >/dev/null 2>&1; then
  PYTHON_BIN="python3"
else
  echo "python interpreter not found" >&2
  exit 127
fi

# Keep bytecode cache in temp for sandboxed environments.
export PYTHONPYCACHEPREFIX="${PYTHONPYCACHEPREFIX:-${TMPDIR:-/tmp}/mini-agent-teams-pycache}"

"$PYTHON_BIN" -m compileall src
"$PYTHON_BIN" -m pytest -q
