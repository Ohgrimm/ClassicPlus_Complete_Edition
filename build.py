"""Repackage current assembled runtime and docs; official tested artifact remains in dist/."""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import json
root=Path(__file__).resolve().parent
version=json.loads((root/"manifest.json").read_text())["version"]
out=root/"dist"/f"ClassicPlus_Complete_Edition_v{version}-repacked.zip"
files=['CHANGELOG.md', 'ClassicPlus_Viola_Questionario_Itens.txt', 'FIX2_NOTES.md', 'FIX3_NOTES.md', 'HOTFIX5_EN.md', 'HOTFIX5_PT-BR.md', 'HOTFIX6_EN.md', 'HOTFIX6_PT-BR.md', 'LICENSE', 'LICENSES/GPL-3.0-only-legacy.txt', 'NOTICE.md', 'README.md', 'REBUILD_NOTES.md', 'REWARDS_APPROVED.txt', 'TEST_RESULTS_FIX4.json', 'TEST_RESULTS_FIX5.json', 'TEST_RESULTS_FIX6.json', 'VIOLA_BALANCE.md', 'main.lua', 'manifest.json', 'options.lua']
out.parent.mkdir(exist_ok=True)
with ZipFile(out,"w",ZIP_DEFLATED) as z:
 for name in files:z.write(root/name,name)
print(out)
