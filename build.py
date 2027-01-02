"""Repackage the assembled Fix 4 runtime; original published ZIP is in dist/. """
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import json
root = Path(__file__).resolve().parent
version = json.loads((root / "manifest.json").read_text())["version"]
out = root / "dist" / f"ClassicPlus_Complete_Edition_v{version}-repacked.zip"
files = ['CHANGELOG.md', 'ClassicPlus_Viola_Questionario_Itens.txt', 'FIX2_NOTES.md', 'FIX3_NOTES.md', 'LICENSE', 'LICENSES/GPL-3.0-only-legacy.txt', 'NOTICE.md', 'README.md', 'REBUILD_NOTES.md', 'REWARDS_APPROVED.txt', 'TEST_RESULTS_FIX4.json', 'VIOLA_BALANCE.md', 'main.lua', 'manifest.json', 'options.lua']
out.parent.mkdir(exist_ok=True)
with ZipFile(out, "w", ZIP_DEFLATED) as z:
    for name in files:
        z.write(root / name, name)
print(out)
