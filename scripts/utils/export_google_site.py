#!/usr/bin/env python3
"""
Export the public ULearn Google Site into local Markdown files while preserving
the navigation hierarchy.
"""

from __future__ import annotations

import os
import re
import sys
import time
from dataclasses import dataclass, field
from typing import List
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

SITE_BASE = "https://sites.google.com/ulearnschool.com/intranet"
FETCH_PREFIX = "https://r.jina.ai/"
HOME_URL = f"{SITE_BASE}/home"
NAV_MARKER = "[ULEARN INTRANET](https://sites.google.com/ulearnschool.com/intranet/home)"
TARGET_ROOT = "/home/hub/www/wiki/Docs/GoogleSite"
USER_AGENT = "WikiSiteExporter/1.0 (+https://hub.ulearnschool.com)"


@dataclass
class NavNode:
    title: str
    url: str
    depth: int
    children: List["NavNode"] = field(default_factory=list)


def fetch_text(url: str) -> str:
    """Fetch a URL via r.jina.ai and return decoded text."""
    full_url = f"{FETCH_PREFIX}{url}"
    req = Request(full_url, headers={"User-Agent": USER_AGENT})
    with urlopen(req) as resp:
        return resp.read().decode("utf-8", errors="ignore")


def split_sections(page_text: str) -> List[str]:
    parts = page_text.split(NAV_MARKER)
    return parts if len(parts) >= 3 else parts + ["", ""]


def parse_nav(nav_block: str) -> List[NavNode]:
    pattern = re.compile(r"^(\s*)\*\s+\[([^\]]+)\]\(([^)]+)\)", re.MULTILINE)
    nodes = []
    for match in pattern.finditer(nav_block):
        indent, title, url = match.groups()
        depth = len(indent) // 4
        nodes.append(NavNode(title=title.strip(), url=url.strip(), depth=depth))
    return nodes


def build_tree(nodes: List[NavNode]) -> List[NavNode]:
    tree: List[NavNode] = []
    stack: List[NavNode] = []
    for node in nodes:
        node.children = []
        if node.depth == 0:
            tree.append(node)
            stack = [node]
            continue
        while len(stack) > node.depth:
            stack.pop()
        if not stack:
            stack = [node]
            tree.append(node)
            continue
        parent = stack[-1]
        parent.children.append(node)
        stack.append(node)
    return tree


def slugify(title: str) -> str:
    safe = title.replace("/", "-").replace("&", "and").strip()
    safe = re.sub(r"[^\w\s.-]", "", safe)
    safe = re.sub(r"\s+", "-", safe)
    safe = re.sub(r"-{2,}", "-", safe).strip("-")
    return safe or "page"


def clean_body(raw_body: str, title: str) -> str:
    body = raw_body
    for footer in ("Report abuse", "Page details", "Page updated"):
        idx = body.find(footer)
        if idx != -1:
            body = body[:idx]
    anchor_only = re.compile(r"^\s*(?:#{1,6}\s*)?\[\]\([^)]+\)\s*$")
    lines = []
    for line in body.splitlines():
        stripped = line.strip()
        if not stripped and (not lines or not lines[-1]):
            continue
        if anchor_only.match(line):
            continue
        lines.append(line.rstrip())
    text = "\n".join(lines).strip()
    if not text:
        return ""
    md_lines = text.splitlines()
    if md_lines:
        first = md_lines[0].strip().lstrip("#").strip()
        underline = md_lines[1].strip() if len(md_lines) > 1 else ""
        if first.lower() == title.lower():
            if md_lines[0].lstrip().startswith("#"):
                md_lines = md_lines[1:]
            elif underline and set(underline) <= {"=", "-"}:
                md_lines = md_lines[2:]
    return "\n".join(md_lines).strip()


def write_markdown(dir_path: str, title: str, source_url: str, body: str) -> None:
    os.makedirs(dir_path, exist_ok=True)
    file_path = os.path.join(dir_path, "index.md")
    header = f"# {title}\n\n> Source: {source_url}\n\n"
    content = header + (body if body else "_Content not available._\n")
    with open(file_path, "w", encoding="utf-8") as fh:
        fh.write(content.rstrip() + "\n")


def export_node(node: NavNode, ancestors: List[str], cache: dict[str, str]) -> None:
    path_titles = ancestors + [node.title]
    dir_path = os.path.join(TARGET_ROOT, *[slugify(t) for t in path_titles])
    body = ""
    if node.url in cache:
        body = cache[node.url]
    else:
        try:
            page_text = fetch_text(node.url)
        except (HTTPError, URLError) as exc:
            body = f"_Unable to fetch content: {exc}_"
        else:
            parts = split_sections(page_text)
            raw_body = parts[2]
            body = clean_body(raw_body, node.title)
        cache[node.url] = body
    write_markdown(dir_path, node.title, node.url, body)
    for child in node.children:
        time.sleep(0.2)
        export_node(child, path_titles, cache)


def main() -> int:
    os.makedirs(TARGET_ROOT, exist_ok=True)
    home_text = fetch_text(HOME_URL)
    nav_block = split_sections(home_text)[1]
    nodes = parse_nav(nav_block)
    tree = build_tree(nodes)
    cache: dict[str, str] = {}
    for node in tree:
        time.sleep(0.2)
        export_node(node, [], cache)
    return 0


if __name__ == "__main__":
    sys.exit(main())
