#!/usr/bin/env python3
"""Convert each repository-root DOCX to same-name GFM Markdown and local assets.

Source wording, table cell order, graphics and footnotes are passed to Pandoc
without editorial rewriting. Word-only pagination/layout cannot be represented
exactly in GitHub Flavored Markdown.
"""
from __future__ import annotations

import argparse
import json
import re
import shutil
import subprocess
import zipfile
from pathlib import Path
from urllib.parse import unquote


def image_paths(markdown: str) -> list[str]:
    html = re.findall(r'<img\b[^>]*\bsrc=["\']([^"\']+)["\']', markdown, re.I)
    md = re.findall(r'!\[[^\]]*\]\(<([^>]+)>\)', markdown)
    md += re.findall(r'!\[[^\]]*\]\(([^()\s]+)(?:\s+"[^"]*")?\)', markdown)
    return [unquote(x) for x in html + md]


def convert(root: Path, pandoc: str, expected: int | None) -> dict:
    sources = sorted(p for p in root.glob('*.docx') if not p.name.startswith('~$'))
    if expected is not None and len(sources) != expected:
        raise RuntimeError(f'Expected {expected} DOCX in {root}; found {len(sources)}')
    if not sources:
        raise RuntimeError('No DOCX files found')
    report: dict = {'docx': len(sources), 'md': 0, 'images': 0, 'documents': []}
    for source in sources:
        stem = source.stem
        target = root / (stem + '.md')
        asset_rel = 'md_assets/' + stem
        asset_dir = root / asset_rel
        if asset_dir.exists():
            shutil.rmtree(asset_dir)
        cmd = [pandoc, source.name, '--from=docx', '--to=gfm+raw_html',
               '--wrap=none', '--extract-media=' + asset_rel,
               '--output=' + target.name]
        result = subprocess.run(cmd, cwd=root, text=True, encoding='utf-8',
                                capture_output=True)
        if result.returncode:
            raise RuntimeError(f'Conversion failed: {source.name}\n{result.stderr}')
        markdown = target.read_text(encoding='utf-8')
        pictures = image_paths(markdown)
        for image in pictures:
            if image.startswith(('https:', 'http:', 'data:')):
                continue
            resolved = (root / image).resolve()
            if not resolved.is_relative_to(root.resolve()) or not resolved.is_file():
                raise RuntimeError(f'Missing image in {target.name}: {image}')
        assets = [p for p in asset_dir.rglob('*') if p.is_file()] if asset_dir.exists() else []
        with zipfile.ZipFile(source) as package:
            media_in_source = sum(n.startswith('word/media/') and not n.endswith('/')
                                  for n in package.namelist())
        if media_in_source and not pictures:
            raise RuntimeError(f'All images lost from {source.name}')
        record = {'source': source.name, 'markdown': target.name,
                  'embedded_images': len(pictures), 'media_files': len(assets),
                  'original_media_files': media_in_source,
                  'markdown_bytes': target.stat().st_size}
        print(json.dumps(record, ensure_ascii=False), flush=True)
        report['documents'].append(record)
        report['images'] += len(assets)
        report['md'] += 1
    return report


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument('--repo-root', type=Path,
                        default=Path(__file__).resolve().parent.parent)
    parser.add_argument('--expected-count', type=int, default=17)
    parser.add_argument('--pandoc', default='pandoc')
    args = parser.parse_args()
    root = args.repo_root.resolve()
    result = convert(root, args.pandoc, args.expected_count)
    print('RESULT ' + json.dumps(result, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()
