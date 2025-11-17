#!/usr/bin/env python3
"""
Re-fetch Google Site pages that previously failed due to rate limiting.
"""

from __future__ import annotations

import sys
import time
from pathlib import Path
from urllib.error import HTTPError, URLError

sys.path.append(str(Path(__file__).resolve().parent))

from export_google_site import (  # noqa: E402
    TARGET_ROOT,
    clean_body,
    fetch_text,
    split_sections,
    write_markdown,
)

PLACEHOLDER = "_Unable to fetch content"


def main() -> int:
    targets = []
    for path in Path(TARGET_ROOT).rglob("index.md"):
        text = path.read_text(encoding="utf-8")
        if PLACEHOLDER not in text:
            continue
        title_line = text.splitlines()[0] if text else ""
        if not title_line.startswith("# "):
            continue
        title = title_line[2:].strip()
        source_line = next((ln for ln in text.splitlines() if ln.startswith("> Source:")), "")
        if not source_line:
            continue
        url = source_line.split(":", 1)[1].strip()
        targets.append((path.parent, title, url))

    if not targets:
        return 0

    for idx, (dir_path, title, url) in enumerate(targets, 1):
        try:
            page_text = fetch_text(url)
        except (HTTPError, URLError) as exc:
            print(f"[{idx}/{len(targets)}] {title} failed: {exc}")
            continue
        body = clean_body(split_sections(page_text)[2], title)
        write_markdown(str(dir_path), title, url, body)
        print(f"[{idx}/{len(targets)}] updated {title}")
        time.sleep(2.0)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
