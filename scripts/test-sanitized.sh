#!/usr/bin/env bash
set -euo pipefail

# Avoid user/global toolchain paths leaking into extension builds.
unset CFLAGS CPPFLAGS LDFLAGS
unset CPATH C_INCLUDE_PATH CPLUS_INCLUDE_PATH
unset LIBRARY_PATH LD_LIBRARY_PATH

if [[ "${1:-}" == "--install" ]]; then
  python -m pip install -e ".[test]"
  shift
fi

exec python -m pytest "$@"
