#!/bin/sh
cd -- "$(dirname -- "$0")" || exit 1
if [ -x .venv/bin/python ]; then
    exec .venv/bin/python main.py
fi
if command -v python3 >/dev/null 2>&1; then
    exec python3 main.py
fi
printf '%s\n' 'Python 3.9 or newer is required.'
exit 1
