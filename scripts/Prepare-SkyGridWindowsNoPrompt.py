"""Copy official installation media and use its bundled no-prompt EFI boot image."""
import io
import shutil
from pathlib import Path
import pycdlib

source=Path('work/server2025/Windows_Server_2025_EVAL_en-us.iso')
destination=Path('C:/ProgramData/SkyGrid/Provisioning/VBR01/Windows_Server_2025_noPrompt.iso')
if not destination.exists():
    shutil.copyfile(source,destination)
boot=io.BytesIO()
iso=pycdlib.PyCdlib()
iso.open(str(source))
iso.get_file_from_iso_fp(boot,udf_path='/efi/microsoft/boot/efisys_noprompt.bin')
iso.close()
length=boot.tell()
boot.seek(0)
with pycdlib.InPlaceEditor(str(destination)) as editor:
    editor.modify_file(boot,length,udf_path='/efi/microsoft/boot/efisys.bin')
print('Prepared no-prompt EFI media from original Microsoft image')
