#!/bin/sh
cd "$(dirname "$0")/.." && ./build.sh >/dev/null && ./tests/run_tests.sh
