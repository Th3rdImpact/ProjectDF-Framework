# Contributing

Run `lua tests/run.lua` from the repository root using Lua 5.3 or 5.4. These tests cover the independent raid logic. Follow the [Studio guide](docs/Studio.md) for the engine integration.

For bug reports include the player count, strike timing, expected result and actual result. For pull requests add a regression test where possible and describe which Studio checks you ran. Keep the example model in sync by running `python3 tools/build.py` from the root. Never include private place files or credentials.
