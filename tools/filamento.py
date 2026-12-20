"""Masa maciza por bandeja para los 3MF de GeeKitar. Ejecutar con Python 3.10+."""
from pathlib import Path
from zipfile import ZipFile
from xml.etree import ElementTree as ET
from math import fsum, pi
import json

ROOT = Path(__file__).resolve().parents[1]
DENSIDAD = 1.27  # g/cm³, supuesto PETG
DIAMETRO = 1.75  # mm

def volumen(m):
    v = [tuple(float(p.get(c)) for c in "xyz") for p in m.find("{*}vertices")]
    def tetra(t):
        (x,y,z),(a,b,c),(i,j,k) = (v[int(t.get("v"+n))] for n in "123")
        return x*(b*k-c*j)+y*(c*i-a*k)+z*(a*j-b*i)
    return abs(fsum(map(tetra, m.find("{*}triangles")))) / 6000

def medir(f):
    with ZipFile(f) as z:
        doc = ET.fromstring(z.read('3D/3dmodel.model'))
    assert doc.get('unit') == 'millimeter'
    result = dict.fromkeys(['Grafito','Cian','Rojo','Natural'],0.)
    objects = {o.get("id"):o for o in doc.findall(".//{*}object")}
    def sumar(item):
        assert item.get("transform") is None
        o = objects[item.get('objectid')]
        m = o.find('{*}mesh')
        if m is not None:
            color = o.get("name") if f.name.startswith("01") else ("Natural" if f.name.startswith("08") else "Grafito")
            result[color] += volumen(m)*DENSIDAD
        else:
            for sub in o.findall('.//{*}component'):
                sumar(sub)
    for item in doc.find('{*}build'):
        sumar(item)
    return result

if __name__ == "__main__":
    datos = {p.stem:medir(p) for p in sorted((ROOT/'Placas-U1').glob('*.3mf'))}
    assert len(datos)==11
    print(json.dumps(datos,indent=2))
    for led in [False,True]:
        seleccion = [v for k,v in datos.items() if k[:2] in ['02','03','04','05','06'] or k=='07-Mesa' or k==('01-Caladas' if led else '01-Macizas') or (led and k.startswith('08'))]
        masa = sum(sum(v.values()) for v in seleccion)
        print('Caladas' if led else 'Macizas', round(masa,2),'g',round(masa/DENSIDAD/(pi*(DIAMETRO/2)**2),2),'m')

