"""Patch the copy of the SK6812MINI-E footprint that is embedded in the AetherPO-Keys PCB file.

The system-library footprint (C5149201) comes with a 3.5 x 3.1 mm cutout whose edges are only 0.10 mm from the LED pads
(JLC rule: 0.152 mm), so the DRC can never be clean with it.  This rewrites the project-local copy only:
  * cutout 3.4 x 3.0 mm (hardware-spec.md), corner radius 0.4 mm
  * the 4 pads move 0.15 mm outwards (centre 2.70 -> 2.85 mm): pad edge to cutout edge 0.30 mm,
    the LED terminals (lead span 5.9 mm) still overlap the pads by 0.95 mm
  * the footprint title gets a suffix so the change is visible in the editor / BOM
  * the tiny "GND" text of the library footprint becomes a pin-1 mark "1"

The script is idempotent: records that already have the new values are left alone.

  python -I patch_led_footprint.py <PCB2.epcb2> [--apply]
(prints the lines it would change; --apply rewrites the file - do it with the EDA session closed)
"""
import json
import re
import shutil
import sys

MOVE_MIL = 0.15 / 0.0254          # 5.9055 mil
OLD_CX = 106.295
NEW_CX = round(OLD_CX + MOVE_MIL, 3)          # 112.2 mil = 2.85 mm
X, Y, R = 66.929, 59.055, 15.748               # 3.4 x 3.0 mm cutout, r 0.4 mm (mil)
NEW_PATH = [-X, Y - R, 'ARC', -90, -X + R, Y, 'L', X - R, Y, 'ARC', -90, X, Y - R, 'L', X, -Y + R, 'ARC', -90, X - R, -Y,
            'L', -X + R, -Y, 'ARC', -90, -X, -Y + R, 'L', -X, Y - R]
SUFFIX = '_AETHERPO-R2'
OLD_TITLE = 'LED-SMD_4P-L3.2-W2.8-LS5.9_SK6812MINI-E'
NEW_TITLE = OLD_TITLE + SUFFIX
NOTE = 'AetherPO copy: cutout 3.4 x 3.0 mm, pads moved 0.15 mm outwards (0.30 mm pad edge to cutout edge)'


def main():
    path = sys.argv[1]
    apply = '--apply' in sys.argv
    raw = open(path, encoding='utf-8', newline='').read()
    crlf = '\r\n' in raw          # a git checkout with autocrlf may have turned the EDA's LF into CRLF: keep that style
    raw = raw.replace('\r\n', '\n')
    assert '\r' not in raw, 'unexpected lone CR in the file'
    parts = raw.split('|\n')
    tail = parts[-1] == ''            # the last record may or may not carry the terminator
    if tail:
        parts = parts[:-1]
    # locate the footprint document
    start = None
    for i, l in enumerate(parts):
        if re.match(r'^\{"type":"DOCHEAD"', l) and '"docType":"FOOTPRINT"' in l and i + 1 < len(parts) and NEW_TITLE[:12] in parts[i + 1]:
            start = i
            break
    if start is None:
        for i, l in enumerate(parts):
            if re.match(r'^\{"type":"DOCHEAD"', l) and '"docType":"FOOTPRINT"' in l and OLD_TITLE in parts[i + 1]:
                start = i
                break
    assert start is not None, 'LED footprint document not found'
    end = next((k for k in range(start + 1, len(parts)) if re.match(r'^\{"type":"DOCHEAD"', parts[k])), len(parts))
    changed = []
    n_fill = n_pad = n_meta = 0
    for i in range(start, end):
        head, body = parts[i].split('||', 1)
        h = json.loads(head)
        b = json.loads(body)
        if h['type'] == 'META':
            if b.get('title') != NEW_TITLE or b.get('description') != NOTE:
                old = b.get('title')
                b['title'] = NEW_TITLE
                b['description'] = NOTE
                n_meta += 1
            else:
                continue
        elif h['type'] == 'FILL' and b.get('layerId') == 12 and isinstance(b.get('path'), list) and b['path'] and isinstance(b['path'][0], (int, float)):
            if abs(b['path'][0]) < 67.5:          # start point x: 68.89 mil = old 3.5 mm cutout, 66.93 = new
                continue                    # already the 3.4 mm cutout
            old = json.dumps(b['path'])[:80]
            b['path'] = [round(v, 3) if isinstance(v, float) else v for v in NEW_PATH]
            n_fill += 1
        elif h['type'] == 'PAD' and abs(abs(b['centerX']) - OLD_CX) < 0.01:
            old = b['centerX']
            b['centerX'] = NEW_CX if b['centerX'] > 0 else -NEW_CX
            n_pad += 1
        elif h['type'] == 'ATTR' and b.get('key') == 'Footprint':
            if b.get('value') != OLD_TITLE:
                continue
            old = b.get('value')
            b['value'] = NEW_TITLE
        elif h['type'] == 'STRING' and b.get('text') == 'GND' and b.get('layerId') == 3:
            old = b.get('text')
            b['text'] = '1'                 # pin-1 mark (GND); reads the same on the 180 deg rotated LEDs
            b['fontSize'] = 24
            b['strokeWidth'] = 4
        else:
            continue
        changed.append((i, h['type'], old))
        parts[i] = head + '||' + json.dumps(b, ensure_ascii=False, separators=(',', ':'))
    # the device record of the LED (footprint name shown in the editor / BOM)
    led_ids = [json.loads(l.split('||')[0])['id'] for l in parts if l.startswith('{"type":"COMPONENT"') and 'SK6812MINI-E' in l]
    assert len(led_ids) == 16, led_ids
    n_dev = 0
    for i, l in enumerate(parts):
        if not l.startswith('{"type":"META"') or (OLD_TITLE not in l and NEW_TITLE not in l):
            continue
        head, body = l.split('||', 1)
        h, b = json.loads(head), json.loads(body)
        attrs = b.get('attributes', {})
        fn = attrs.get('FootprintName')
        if not isinstance(fn, str):
            continue
        fn = json.loads(fn)
        assert fn.get('name') in (OLD_TITLE, NEW_TITLE), fn
        if fn['name'] == NEW_TITLE and attrs.get('Footprint') != OLD_TITLE:
            continue                    # already patched
        old = fn['name']
        fn['name'] = NEW_TITLE
        attrs['FootprintName'] = json.dumps(fn, ensure_ascii=False, separators=(',', ':'))
        if attrs.get('Footprint') == OLD_TITLE:
            attrs['Footprint'] = NEW_TITLE
        b['attributes'] = attrs
        parts[i] = head + '||' + json.dumps(b, ensure_ascii=False, separators=(',', ':'))
        n_dev += 1
        changed.append((i, 'META(DEVICE)', old))
    assert n_dev in (0, 1), n_dev
    # on a fresh file: 1 cutout, 4 pads, 1 meta, 1 device meta; on an already patched file all of these are 0
    assert n_fill in (0, 1) and n_pad in (0, 4) and n_meta in (0, 1), (n_fill, n_pad, n_meta)
    print('footprint doc parts %d..%d | cutout fills %d | pads %d | device meta %d' % (start, end, n_fill, n_pad, n_dev))
    for c in changed[:12]:
        print('  part %d %s: %s' % (c[0], c[1], str(c[2])[:100]))
    out = '|\n'.join(parts) + ('|\n' if tail else '')
    if crlf:
        out = out.replace('\n', '\r\n')
    if apply:
        shutil.copy2(path, path + '.bak-before-led-patch')
        open(path, 'w', encoding='utf-8', newline='').write(out)
        print('APPLIED: wrote %s (%d -> %d bytes)' % (path, len(raw), len(out)))
    else:
        print('dry run: %d bytes -> %d bytes (use --apply to write)' % (len(raw), len(out)))
        open(path + '.patched-dryrun', 'w', encoding='utf-8', newline='').write(out)
        print('dry-run copy:', path + '.patched-dryrun')


if __name__ == '__main__':
    main()
