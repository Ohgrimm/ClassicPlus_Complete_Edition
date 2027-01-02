# Fix 8 synthetic tests
From Complete root, create a scratch test tree:
    mkdir -p cpbag8 cpwork
    ln -s ../modules/items cpbag8/Items
    ln -s ../modules/exploration cpbag8/Exploration
    ln -s ../modules/battle cpbag8/Battle
    ln -s ../modules/battle cpwork/Battle
Run texlua tests/fix8/test_fix8.lua, texlua tests/fix8/test_shortcuts_fix8.lua, texlua tests/fix8/test_menu_fix8.lua, texlua tests/fix8/test_fix7.lua cpbag8, texlua tests/fix8/test_battle_entry_fix7.lua.
Mocked engine surfaces; not Android verification.
