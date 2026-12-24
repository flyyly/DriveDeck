"""Build the standalone DriveDeck MAML app card package."""
from __future__ import annotations

import hashlib
import io
import json
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CARD = ROOT / "appcard"
RELEASES = ROOT / "releases"
FIXED_TIME = (2026, 12, 24, 0, 0, 0)


def entry(name: str, mode: int = 0o100644) -> zipfile.ZipInfo:
    info = zipfile.ZipInfo(name, FIXED_TIME)
    info.create_system = 0
    info.external_attr = mode << 16
    info.compress_type = zipfile.ZIP_DEFLATED
    return info


def make_maml_zip() -> bytes:
    buffer = io.BytesIO()
    with zipfile.ZipFile(buffer, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        archive.writestr(entry("manifest.xml"), (CARD / "manifest.xml").read_bytes(), compresslevel=9)
        for path in sorted((CARD / "assets").rglob("*")):
            if path.is_file():
                archive.writestr(entry(path.relative_to(CARD).as_posix()), path.read_bytes(), compresslevel=9)
    return buffer.getvalue()


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def main() -> None:
    RELEASES.mkdir(parents=True, exist_ok=True)
    config = json.loads((CARD / "card.json").read_text(encoding="utf-8"))
    version = config["version"]
    maml = make_maml_zip()
    raw = RELEASES / f"DriveDeck-AppCard-{version}.mrc"
    raw.write_bytes(maml)

    resource_root = "/data/system/theme_magic/users/0/back_screen_card/" + config["id"]
    app_name = json.dumps(config["appName"], ensure_ascii=False, separators=(",", ":"))
    app_info_entry = {
        "resId": config["id"],
        "appName": app_name,
        "mtzPath": resource_root + "/rearscreen",
        "bindApp": config["bindApp"],
        "appIconPath": resource_root + "/app/app_icon.png",
        "previewLightPath": resource_root + "/preview/preview_rearscreen_popsicle_0.jpg",
        "previewDarkPath": resource_root + "/preview/preview_rearscreen_popsicle_dark_0.jpg",
        "isGame": config["isGame"],
        "isPreset": config["isPreset"],
        "appCardType": config["appCardType"],
    }
    fragment = RELEASES / f"DriveDeck-AppCard-{version}.appinfo.json"
    fragment.write_text(json.dumps([app_info_entry], ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    bundle = RELEASES / f"DriveDeck-AppCard-{version}.zip"
    with zipfile.ZipFile(bundle, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        archive.writestr(entry("rearscreen"), maml, compresslevel=9)
        for relative in (
            "description.xml", "meta.json",
            "app/app_icon.png", "app/app_icon_dark.png",
            "preview/preview_rearscreen_popsicle_0.jpg",
            "preview/preview_rearscreen_popsicle_dark_0.jpg",
        ):
            archive.writestr(entry(relative), (CARD / relative).read_bytes(), compresslevel=9)

    print(f"Built {bundle.name} ({bundle.stat().st_size} bytes, sha256 {sha256(bundle.read_bytes())})")
    print(f"Built {raw.name} ({raw.stat().st_size} bytes, sha256 {sha256(maml)})")
    print(f"Wrote {fragment.name} (appInfo.json registry fragment for root installs)")


if __name__ == "__main__":
    main()
