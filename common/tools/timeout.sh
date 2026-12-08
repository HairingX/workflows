#!/bin/bash
# Installs pytest-timeout with the Python $1, where the repository's own test tools leave it out,
# so that the tests' --timeout can fail a test that hangs.
set -eo pipefail

if ! "$1" -c 'import pytest_timeout' 2>/dev/null; then
  "$1" -m pip install pytest-timeout==2.5.0
fi
