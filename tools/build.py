"""Package both scripts as a Roblox XML model."""
import xml.etree.ElementTree as ET
from pathlib import Path

root = ET.Element("roblox", version="4")
def item(parent, kind, name, path=None):
    node = ET.SubElement(parent, "Item", {"class": kind, "referent": "RBX"+name})
    props = ET.SubElement(node, "Properties")
    ET.SubElement(props, "string", name="Name").text = name
    if path:
        ET.SubElement(props, "ProtectedString", name="Source").text = Path(path).read_text(encoding="utf-8")
    return node

folder = item(root, "Folder", "RiftBeacon")
item(folder, "ModuleScript", "Raid", "src/Raid.lua")
item(folder, "Script", "Beacon", "examples/Beacon.server.lua")
ET.ElementTree(root).write("RiftBeacon.rbxmx", encoding="utf-8")
