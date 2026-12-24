"""Static checks for the DriveDeck app card release and its APK entry."""
from __future__ import annotations

import json
import zipfile
from pathlib import Path
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
RELEASES = ROOT / "releases"


def require(condition: bool, message: str) -> None:
    if not condition:
        raise AssertionError(message)


def read_zip(path: Path) -> dict[str, bytes]:
    with zipfile.ZipFile(path) as archive:
        names = archive.namelist()
        require(len(names) == len(set(names)), f"duplicate zip entries: {path.name}")
        require(all(not n.startswith("/") and ".." not in n.split("/") for n in names), f"unsafe zip path: {path.name}")
        return {name: archive.read(name) for name in names}


def main() -> None:
    config = json.loads((ROOT / "appcard" / "card.json").read_text(encoding="utf-8"))
    version = config["version"]
    card_id = config["id"]
    bundle = RELEASES / f"DriveDeck-AppCard-{version}.zip"
    files = read_zip(bundle)
    required = {
        "rearscreen", "description.xml", "meta.json", "app/app_icon.png", "app/app_icon_dark.png",
        "preview/preview_rearscreen_popsicle_0.jpg", "preview/preview_rearscreen_popsicle_dark_0.jpg",
    }
    require(set(files) == required, "unexpected or missing app card bundle entries")

    desc = ET.fromstring(files["description.xml"])
    require(desc.findtext("title") == "驭屏车控", "wrong card title")
    require(desc.findtext("resourceType") == "rearscreen", "wrong card resourceType")
    require(desc.findtext("appName") == "驭屏车控", "wrong card appName")
    meta = json.loads(files["meta.json"])
    require(meta["id"] == "back_screen_card_" + card_id, "meta id mismatch")

    inner = RELEASES / f"DriveDeck-AppCard-{version}.mrc"
    require(inner.read_bytes() == files["rearscreen"], "raw MRC differs from bundle rearscreen")
    maml_files = read_zip(inner)
    require("manifest.xml" in maml_files and "assets/card_bg.jpg" in maml_files, "missing MAML assets")
    widget = ET.fromstring(maml_files["manifest.xml"])
    require(widget.tag == "Widget" and widget.attrib.get("version") == "2", "invalid MAML Widget root")
    for image in widget.iter("Image"):
        src = image.attrib.get("src", "")
        require(src in maml_files, f"missing Image asset: {src}")
    intents = list(widget.iter("IntentCommand"))
    require(len(intents) == 2, "expected init and button IntentCommands")
    for intent in intents:
        require(intent.attrib.get("action") == "com.drivedeck.app.action.OPEN_REAR", "wrong Intent action")
        require(intent.attrib.get("package") == "com.drivedeck.app", "wrong Intent package")
        require(intent.attrib.get("class") == "com.drivedeck.rear.CardEntry", "wrong Intent class")
    require(b"<Triggers>" in maml_files["manifest.xml"] and b"action=\"up\"" in maml_files["manifest.xml"], "missing button trigger")

    fragment = RELEASES / f"DriveDeck-AppCard-{version}.appinfo.json"
    entry = json.loads(fragment.read_text(encoding="utf-8"))
    require(len(entry) == 1 and entry[0]["resId"] == card_id, "bad appInfo fragment")
    item = entry[0]
    require(item["appCardType"] == 1 and item["isPreset"] is False, "bad app card type")
    require(item["mtzPath"].endswith(f"/back_screen_card/{card_id}/rearscreen"), "bad mtzPath")
    require(json.loads(item["appName"])["zh_CN"] == "驭屏车控", "bad localized appName")

    manifest = (ROOT / "app" / "AndroidManifest.xml").read_text(encoding="utf-8")
    require("com.drivedeck.rear.CardEntry" in manifest and "com.drivedeck.app.action.OPEN_REAR" in manifest, "APK manifest missing CardEntry")
    apk = RELEASES / "DriveDeck-2.3.0.apk"
    require(apk.is_file() and apk.stat().st_size > 1000000, "APK release missing")
    print("OK app card bundle, MAML, registry fragment, and APK entry")


if __name__ == "__main__":
    main()
