# Testing
Requires Python 3 and Lua 5.2+ (LuaTeX's `texlua` works).
The fixtures use the original mod entrypoints or excerpts with stubbed game
APIs, not ROM or game assets.

Run from the project root:
```sh
python3 build.py
python3 tests/run.py
```

The runner stages copies in a temporary directory using legacy test layout
(exp/items/battle/complete). This does not alter checked-in source.
Report Android tests separately; these tests do not prove in-game rendering,
save compatibility, actual performance or device behavior.
