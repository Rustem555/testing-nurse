"""Report licenses of packages resolved by Flutter; do not infer missing rights."""
import json
from pathlib import Path
from urllib.parse import urlparse, unquote
from urllib.request import url2pathname
config = Path(".dart_tool/package_config.json").resolve()
for package in sorted(json.loads(config.read_text())["packages"], key=lambda p:p["name"]):
    if package["name"] == "testing_nurse":
        continue
    uri = urlparse(package["rootUri"])
    root = Path(url2pathname(unquote(uri.path))) if uri.scheme == "file" else config.parent / unquote(package["rootUri"])
    licenses = [p for p in root.glob("LICENSE*") if p.is_file()]
    labels = set()
    for p in licenses:
        s = p.read_text(errors="replace").lower()
        if "permission is hereby granted, free of charge" in s: labels.add("MIT-like")
        if "redistribution and use in source and binary forms" in s: labels.add("BSD-like")
        if "apache license" in s and "version 2.0" in s: labels.add("Apache-2.0-like")
        if "gnu general public license" in s: labels.add("GPL-family text")
        if "mozilla public license" in s: labels.add("MPL-like")
    print(f"{package['name']}\t{', '.join(sorted(labels)) or 'REVIEW'}\t{', '.join(p.name for p in licenses) or 'NO LICENSE FOUND'}")
