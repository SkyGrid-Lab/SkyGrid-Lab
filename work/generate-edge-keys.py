from base64 import b64encode
from pathlib import Path

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric.x25519 import X25519PrivateKey


def generate(prefix: Path) -> str:
    private = X25519PrivateKey.generate()
    private_raw = private.private_bytes(
        serialization.Encoding.Raw,
        serialization.PrivateFormat.Raw,
        serialization.NoEncryption(),
    )
    public_raw = private.public_key().public_bytes(
        serialization.Encoding.Raw,
        serialization.PublicFormat.Raw,
    )
    prefix.with_suffix(".private").write_text(b64encode(private_raw).decode() + "\n")
    prefix.with_suffix(".public").write_text(b64encode(public_raw).decode() + "\n")
    return b64encode(public_raw).decode()


destination = Path(r"C:\ProgramData\SkyGrid\Keys")
destination.mkdir(parents=True, exist_ok=True)
for name in ("skygrid-edge01-wg", "skygrid-util01-wg"):
    public_path = (destination / name).with_suffix(".public")
    if public_path.exists():
        public = public_path.read_text().strip()
    else:
        public = generate(destination / name)
    print(f"{name}: {public}")
