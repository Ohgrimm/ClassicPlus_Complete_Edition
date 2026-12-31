#!/usr/bin/env python3
from pathlib import Path
import shutil, subprocess, tempfile, re, sys
root=Path(__file__).resolve().parents[1]
lua=shutil.which("texlua") or shutil.which("lua")
if not lua: sys.exit("Install Lua 5.2+ or texlua.")
with tempfile.TemporaryDirectory() as folder:
    tmp=Path(folder)
    for name,src in (("exp","exploration"),("items","items"),("battle","battle")):
        shutil.copytree(root/"modules"/src,tmp/name)
    (tmp/"complete").mkdir()
    shutil.copy2(root/"main.lua",tmp/"complete"/"main.lua")
    shutil.copy2(root/"tests"/"test_complete.lua",tmp/"complete"/"test_complete.lua")
    tests=[
      (tmp,["exp/tests/test_integration.lua"]),
      (tmp,["exp/tests/test_menu.lua"]),
      (tmp,["exp/tests/test_r31_cross.lua"]),
      (tmp/"exp",["tests/test_itemfinder_gate.lua"]),
      (tmp/"exp",["tests/test_itemfinder_views.lua"]),
      (tmp/"exp",["tests/test_move7_tm.lua"]),
      (tmp/"exp",["tests/test_r32_grass_badges.lua"]),
      (tmp/"exp",["tests/test_r33_dexnav_switch.lua"]),
      (tmp/"exp",["tests/test_r34_fishing.lua"]),
      (tmp/"exp",["tests/test_r34_shortcuts.lua"]),
      (tmp/"exp",["tests/test_r35_catalog.lua"]),
      (tmp/"exp",["tests/test_r36_r37.lua"]),
      (tmp/"exp",["tests/test_rematch_bridge.lua","../battle/main.lua"]),
      (tmp/"items",["tests/test_hiker_collision.lua"]),
      (tmp/"items",["tests/test_coin_case.lua"]),
      (tmp/"items",["tests/test_rocket_merchant.lua"]),
      (tmp/"battle",["tests/test_battle.lua"]),
      (tmp/"battle",["tests/test_rematch_cooldown.lua","../exp/main.lua"]),
      (tmp/"battle",["tests/test_special_rematches.lua"]),
      (tmp,["complete/test_complete.lua"]),
    ]
    total=0
    for cwd,args in tests:
        result=subprocess.run([lua,*args],cwd=cwd,text=True,capture_output=True)
        print(result.stdout,end="",flush=True)
        if result.returncode:
            print(result.stderr);sys.exit(result.returncode)
        total+=sum(map(int,re.findall(r"PASS: (\d+)",result.stdout)))
    print(f"Total: {total} synthetic assertions.")
