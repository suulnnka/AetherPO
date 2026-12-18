"""Post-process the AetherPO-Keys Gerber zip: drop the 16 MX centre holes (Ø4.2 NPTH, drill tool T03).

The LCEDA system-library MX footprint (KEY-TH_CPG1511F01S0X) carries an NPTH centre hole as a footprint-internal
fill; the CLI cannot edit library footprints.  The WS2812 sits in the switch centre, so the hole must not be drilled.

  python -I fix_drill.py <in.zip> <out.zip>
"""
import re
import sys
import zipfile

HOLE = '4.19999'      # C4.19999 METRIC


def fix_npth(txt):
    lines = txt.split('\n')
    out, skip = [], False
    removed = []
    tool = None
    for l in lines:
        m = re.match(r'^T(\d+)C([\d.]+)$', l.strip())
        if m and m.group(2) == HOLE:
            tool = m.group(1)
            skip = True          # its definition line and the ';Hole size n = ...' comment before it
            if out and out[-1].startswith(';Hole size'):
                out.pop()
            continue
        if re.match(r'^T\d+C', l.strip()):
            skip = False
        m2 = re.match(r'^T(\d+)$', l.strip())
        if m2:
            skip = (m2.group(1) == tool)
            if skip:
                continue
        if skip and re.match(r'^X-?[\d.]+Y-?[\d.]+$', l.strip()):
            removed.append(l.strip())
            continue
        out.append(l)
    return '\n'.join(out), tool, removed


def main():
    src, dst = sys.argv[1], sys.argv[2]
    zin = zipfile.ZipFile(src)
    zout = zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED)
    for info in zin.infolist():
        data = zin.read(info.filename)
        if info.filename == 'Drill_NPTH_Through.DRL':
            txt = data.decode('utf-8')
            new, tool, removed = fix_npth(txt)
            assert tool and len(removed) == 16, (tool, len(removed))
            assert HOLE not in new and ('T%s' % tool) not in new
            data = new.encode('utf-8')
            print('Drill_NPTH_Through.DRL: removed tool T%s (diameter %s mm) and %d hits' % (tool, HOLE, len(removed)))
        if info.filename == 'Gerber_DrillDrawingLayer.GDD':
            print('dropped Gerber_DrillDrawingLayer.GDD (drill drawing still shows the 16 removed holes; not used for fabrication)')
            continue
        zout.writestr(info, data)
    zout.close()
    print('wrote', dst)


if __name__ == '__main__':
    main()
