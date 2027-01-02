"""Repackage Fix 11.2 from checked-in integrated runtime (official artifact in dist/)."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import json, os, subprocess
root=Path(__file__).resolve().parent
version=json.loads((root/"manifest.json").read_text())["version"]
out=root/"dist"/f"ClassicPlus_Complete_Edition_v{version}-repacked.zip"
files=['CHANGELOG.md', 'ClassicPlus_Viola_Questionario_Itens.txt', 'FIX2_NOTES.md', 'FIX3_NOTES.md', 'FIX8_EN.md', 'FIX8_PT-BR.md', 'FIX9_EN.md', 'FIX9_PT-BR.md', 'FIX11_2_EN.md', 'FIX11_2_PT-BR.md', 'TEST_RESULTS_FIX11_2.json', 'FIX11_1_EN.md', 'FIX11_1_PT-BR.md', 'TEST_RESULTS_FIX11_1.json', 'FIX11_EN.md', 'FIX11_PT-BR.md', 'TEST_RESULTS_FIX11.json', 'FIX10_EN.md', 'FIX10_PT-BR.md', 'HOTFIX5_EN.md', 'HOTFIX5_PT-BR.md', 'HOTFIX6_EN.md', 'HOTFIX6_PT-BR.md', 'HOTFIX7_EN.md', 'HOTFIX7_PT-BR.md', 'LICENSE', 'LICENSES/GPL-3.0-only-legacy.txt', 'NOTICE.md', 'README.md', 'REBUILD_NOTES.md', 'REWARDS_APPROVED.txt', 'SELECT_HOTFIX_EN.md', 'SELECT_HOTFIX_PT-BR.md', 'TEST_RESULTS_FIX4.json', 'TEST_RESULTS_FIX5.json', 'TEST_RESULTS_FIX6.json', 'TEST_RESULTS_FIX7.json', 'TEST_RESULTS_FIX8.json', 'TEST_RESULTS_FIX8_PREVIEW2.json', 'TEST_RESULTS_FIX9.json', 'TEST_RESULTS_FIX10.json', 'VIOLA_BALANCE.md', 'avatar/bike.png', 'avatar/surf.png', 'avatar/walk.png', 'main.lua', 'manifest.json', 'options.lua']
lua51=os.environ.get("LUA51","lua5.1")
subprocess.run([lua51,"-e",'assert(_VERSION=="Lua 5.1"); assert(loadfile("main.lua")); assert(loadfile("options.lua"))'],cwd=root,check=True)
out.parent.mkdir(exist_ok=True)
with ZipFile(out,"w",ZIP_DEFLATED,compresslevel=9) as z:
    for name in files: z.write(root/name,name)
print(out)
