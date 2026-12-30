"""SENTRY entry point. Implementation lives in sentry.cli.app."""
import sys

if sys.version_info < (3, 9):
    raise SystemExit("Python 3.9 or newer is required.")

from sentry.cli.app import main

if __name__ == "__main__":
    raise SystemExit(main())
