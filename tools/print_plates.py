"""Export flat multicolour panels and arrange the other parts for a 270 mm U1."""
import shutil
import struct
import subprocess
import sys
import zipfile
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
DEST = ROOT / "dist" / "Placas-U1"
STL = ROOT / "dist" / "parts"
SCAD = shutil.which("openscad.com") or shutil.which("openscad") or r"C:\Program Files\OpenSCAD (Nightly)\openscad.com"
COLORS = [("Grafito", "#172332"), ("Cian", "#29F2FA"), ("Rojo", "#FF293B")]
NS = "http://schemas.microsoft.com/3dmanufacturing/core/2015/02"
TYPE_XML = """<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/></Types>"""
RELS = """<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Target="/3D/3dmodel.model" Id="rel1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/></Relationships>"""


def export_layer(pair):
    variant, layer = pair
    folder = DEST / ("01-Macizas" if variant=="flat" else "01-Caladas")
    folder.mkdir(exist_ok=True, parents=True)
    dest = folder / (COLORS[layer][0] + ".stl")
    cmd = [SCAD, "-o", str(dest), "--export-format", "binstl",
           "-D", f'part="{variant}"', "-D", 'panel_layer="' + ("base","cyan","red")[layer] + '"',
           str(ROOT / "geekitar.scad")]
    run = subprocess.run(cmd, text=True, capture_output=True, check=True)
    if "ERROR:" in run.stderr or "WARNING:" in run.stderr:
        raise RuntimeError(run.stderr)
    print(dest.name, variant, flush=True)


def mesh(path, rotation=""):
    triangles, index = [], {}
    data = path.read_bytes()
    assert len(data) == 84+50*struct.unpack_from("<I", data, 80)[0]
    for t in struct.iter_unpack("<12fH", data[84:]):
        face = []
        for x,y,z in (t[3:6],t[6:9],t[9:12]):
            xyz = {"L":(-z,y,x),"R":(z,y,-x),"flip":(x,-y,-z),"spin":(-y,x,z)}.get(rotation,(x,y,z))
            face.append(index.setdefault(xyz,len(index)))
        triangles.append(face)
    edges = Counter((t[i],t[(i+1)%3]) for t in triangles for i in range(3))
    assert all(a!=b and n==1 and edges[b,a]==1 for (a,b),n in edges.items()), path
    return list(index), triangles


def plate(name, layout, multicolor=False):
    model = ET.Element("model",unit="millimeter",xmlns=NS)
    resources = ET.SubElement(model,"resources")
    mats = ET.SubElement(resources,"basematerials",id="1")
    for label,color in COLORS:
        ET.SubElement(mats,"base",name=label,displaycolor=color+"FF")
    build = ET.SubElement(model,"build")
    bounds = []
    for i,(src,rotation,x,y) in enumerate(layout):
        vertices,faces = mesh(src,rotation)
        low = [min(v) for v in zip(*vertices)]
        high = [max(v) for v in zip(*vertices)]
        if multicolor:
            delta = (0,0,0)
            assert abs(low[2]-(0 if not i else 1.8))<.001
        else:
            delta = (x-low[0],y-low[1],-low[2])
        lo = [a+b for a,b in zip(low,delta)]
        hi = [a+b for a,b in zip(high,delta)]
        assert min(lo)>=-0.001 and max(hi)<=265.001 and min(lo[:2])>=4.999,(name,lo,hi)
        if not multicolor:
            for a,b in bounds:
                assert any(hi[j]+3<=a[j] or lo[j]>=b[j]+3 for j in (0,1)),(src,a,b,lo,hi)
        bounds.append((lo,hi))
        obj = ET.SubElement(resources,"object",id=str(i+2),name=src.stem,type="model",
                            pid="1",pindex=str(i if multicolor else 0))
        geo = ET.SubElement(obj,"mesh")
        pts = ET.SubElement(geo,"vertices")
        for v in vertices:
            ET.SubElement(pts,"vertex",**{k:format(a+b,'.9g') for k,a,b in zip('xyz',v,delta)})
        tris = ET.SubElement(geo,"triangles")
        for a,b,c in faces:
            ET.SubElement(tris,"triangle",v1=str(a),v2=str(b),v3=str(c))
        if not multicolor:
            ET.SubElement(build,"item",objectid=str(i+2))
    if multicolor:
        group = ET.SubElement(resources,"object",id="10",name=name,type="model")
        parts = ET.SubElement(group,"components")
        for i in range(3):
            ET.SubElement(parts,"component",objectid=str(i+2))
        ET.SubElement(build,"item",objectid="10")
    path = DEST / (name+".3mf")
    with zipfile.ZipFile(path,"w",zipfile.ZIP_DEFLATED) as out:
        out.writestr("[Content_Types].xml",TYPE_XML)
        out.writestr("_rels/.rels",RELS)
        out.writestr("3D/3dmodel.model",ET.tostring(model,encoding="utf-8",xml_declaration=True))
    print(name,flush=True)


def main():
    DEST.mkdir(exist_ok=True, parents=True)
    if "--reuse" not in sys.argv:
        with ThreadPoolExecutor(max_workers=2) as executor:
            list(executor.map(export_layer,[(p,i) for p in ("flat","flat_led") for i in range(3)]))
    for name in ("01-Macizas","01-Caladas"):
        plate(name,[(DEST/name/(c+".stl"),"",0,0) for c,_ in COLORS],True)
    def parts(name,*items):
        plate(name,[(STL/(n+".stl"),r,x,y) for n,r,x,y in items])
    for i,side in enumerate(("left","right")):
        parts(f"0{2+i}-Chasis-{side}",("shell_"+side,"",54,23))
        parts(f"0{4+i}-Cuna-{side}",("cradle_"+side,"",54,18),("rear_"+side,"flip",54,208))
    parts("06-Bandejas",("landingship_tray","",10,10),("cable_tray","",153,12),
          ("powerbank_tray","",10,130),("seam_joiner","",182,152),("seam_rear","",182,190))
    for name,variant in (("07-Mesa","desk"),("07-Correa","strap")):
        parts(name,(variant+"_side","L",38,23),(variant+"_side_right","R",146,23))
    parts("08-Difusores",("diffuser","",46,48),("diffuser","flip",46,146))
    parts("00-Pruebas",("insert_coupon","",45,90),("retainer_coupon","L",108,90),
          ("stop_coupon","",108,155),("speaker_seat","",185,90),("speaker_bridge","",185,132),
          ("midi_gauge","",64,190),("midi_plate","",182,165))

if __name__=="__main__":
    main()
