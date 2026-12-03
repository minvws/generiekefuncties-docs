#!/usr/bin/env python3
"""Generate the coverage areas of this guide (one Bundle with Locations country → province → PC4) from CBS open data.

Provinces come from CBS Gebiedsindelingen (a cbsgebiedsindelingen<year>.gpkg). Postal-code areas (PC4)
come from the CBS PC4 dataset zip (https://download.cbs.nl/postcode/), which contains
cbs_pc4_<year>_v<n>.gpkg and the PC6-house-number table pc6hnr<date>_gwb.zip. Each PC4 area is part of
the province of the municipality where most of its addresses are; each province is part of the Netherlands.
Instance ids are UUIDv5 values derived from the CBS codes, so regenerating with a newer CBS edition keeps
the ids of existing areas and adds new PC4 areas. Each area has an identifier with system
https://www.cbs.nl/postcode and a value such as NL, PV-Gelderland or PC4-1013:

    python3 publication/coverage-areas/generate.py --gebiedsindelingen temp-docs/cbsgebiedsindelingen2026.gpkg \\
      --pc4 https://download.cbs.nl/postcode/2026-cbs_pc4_2025_v1.zip

With --boundaries, each area also gets its simplified boundary as WGS84 GeoJSON (location-boundary-geojson
extension). That requires shapely and pyproj, for example in a throwaway container:

    docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -v "$PWD":/repo -w /repo python:3.12-slim \\
      sh -c 'pip install -q --target /tmp/pylib shapely pyproj && PYTHONPATH=/tmp/pylib python3 \\
      publication/coverage-areas/generate.py --boundaries --gebiedsindelingen temp-docs/cbsgebiedsindelingen2026.gpkg \\
      --pc4 https://download.cbs.nl/postcode/2026-cbs_pc4_2025_v1.zip'
"""

import argparse
import base64
import collections
import csv
import functools
import io
import json
import re
import shutil
import sqlite3
import tempfile
import urllib.request
import uuid
import zipfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
DEFAULT_OUTPUT = REPO / "input/fsh/coverage-areas.fsh"
ID_NAMESPACE = "https://fhir.generiekefuncties.nl/coverage-area/"
IDENTIFIER_SYSTEM = "https://www.cbs.nl/postcode"
BASE_URL = "https://fhir.generiekefuncties.nl"
BUNDLE_ID = "coverage-areas"
COUNTRY = {"level": "land", "code": "NL", "name": "Nederland"}


def gpkg_geometry(blob):
    """Decode a GeoPackage geometry blob (header and optional envelope, followed by WKB); needs shapely."""
    from shapely import wkb

    envelope = {0: 0, 1: 32, 2: 48, 3: 48, 4: 64}[(blob[3] >> 1) & 7]
    return wkb.loads(bytes(blob[8 + envelope:]))


def rounded(coordinates):
    if coordinates and isinstance(coordinates[0], float):
        return [round(coordinates[0], 5), round(coordinates[1], 5)]
    return [rounded(c) for c in coordinates]


def geojson(geometry, tolerance):
    import numpy
    from shapely import transform
    from shapely.geometry import mapping

    simple = geometry.simplify(tolerance, preserve_topology=True)
    if simple.is_empty:
        simple = geometry
    to_wgs84 = rd_to_wgs84()
    wgs84 = transform(simple, lambda xy: numpy.column_stack(to_wgs84.transform(xy[:, 0], xy[:, 1])))
    shape = mapping(wgs84)
    return json.dumps({"type": shape["type"], "coordinates": rounded(shape["coordinates"])}, separators=(",", ":"))


@functools.cache
def rd_to_wgs84():
    from pyproj import Transformer

    return Transformer.from_crs(28992, 4326, always_xy=True)


def identifier_value(area):
    """Identifier value for the system IDENTIFIER_SYSTEM, e.g. NL, PV-Gelderland or PC4-1013."""
    return {"land": area["code"], "provincie": f"PV-{area.get('name')}", "pc4": f"PC4-{area['code']}"}[area["level"]]


def instance_name(location_id):
    return f"CoverageArea-{location_id}"


def area_id(level, code):
    key = f"PC4-{code}" if level == "pc4" else code
    return str(uuid.uuid5(uuid.NAMESPACE_URL, ID_NAMESPACE + key))


def open_pc4_zip(source, workdir):
    """Return (PC4 GeoPackage path, PC6 csv rows, file names) from a CBS PC4 dataset zip (path or URL)."""
    path = Path(source)
    if re.match(r"https?://", source):
        path = workdir / source.rsplit("/", 1)[-1]
        with urllib.request.urlopen(source) as response, path.open("wb") as f:
            shutil.copyfileobj(response, f)
    archive = zipfile.ZipFile(path)
    gpkg_name = next(n for n in archive.namelist() if re.search(r"cbs_pc4_[^/]*\.gpkg$", n))
    gpkg = workdir / Path(gpkg_name).name
    with archive.open(gpkg_name) as src, gpkg.open("wb") as dst:
        shutil.copyfileobj(src, dst)
    pc6_zip_name = next(n for n in archive.namelist() if re.search(r"pc6hnr[^/]*\.zip$", n))
    pc6_archive = zipfile.ZipFile(io.BytesIO(archive.read(pc6_zip_name)))
    pc6_name = next(n for n in pc6_archive.namelist() if re.search(r"pc6hnr[^/]*\.csv$", n))
    rows = csv.DictReader(io.TextIOWrapper(pc6_archive.open(pc6_name), encoding="utf-8-sig"), delimiter=";")
    return gpkg, rows, (Path(gpkg_name).name, Path(pc6_zip_name).name)


def load_areas(gebiedsindelingen, pc4_gpkg, pc6_rows, tolerance, boundaries):
    geb = sqlite3.connect(f"file:{gebiedsindelingen}?mode=ro", uri=True)
    provinces = list(geb.execute("select statcode, statnaam, geom from provincie_gegeneraliseerd order by statcode"))
    municipality_province = dict(geb.execute("select gm_code, pv_code from gebiedsindelingen_register"))

    column = next(name for name in pc6_rows.fieldnames if name.startswith("Gemeente"))
    addresses = collections.defaultdict(collections.Counter)
    for row in pc6_rows:
        addresses[row["PC6"][:4]]["GM" + row[column]] += 1

    country = dict(COUNTRY)
    areas = [country]
    if boundaries:
        from shapely import union_all

        country["geojson"] = geojson(union_all([gpkg_geometry(g) for _, _, g in provinces]), tolerance * 8)
    for code, name, blob in provinces:
        area = {"level": "provincie", "code": code, "name": name, "parent": "NL"}
        if boundaries:
            area["geojson"] = geojson(gpkg_geometry(blob), tolerance * 4)
        areas.append(area)

    municipalities = None
    pc4 = sqlite3.connect(f"file:{pc4_gpkg}?mode=ro", uri=True)
    table = next(t for (t,) in pc4.execute("select table_name from gpkg_contents where data_type = 'features'"))
    for postcode, blob in pc4.execute(f'select postcode, geom from "{table}" order by postcode'):
        postcode = str(postcode)
        if addresses.get(postcode):
            municipality = addresses[postcode].most_common(1)[0][0]
        else:  # no addresses: the municipality with the largest overlap (needs shapely)
            if municipalities is None:
                municipalities = {c: gpkg_geometry(g) for c, g in geb.execute("select statcode, geom from gemeente_gegeneraliseerd")}
            geometry = gpkg_geometry(blob)
            municipality = max(municipalities, key=lambda c: municipalities[c].intersection(geometry).area)
        if municipality not in municipality_province:
            raise SystemExit(f"PC4 {postcode}: municipality {municipality} is not in the gebiedsindelingen")
        area = {"level": "pc4", "code": postcode, "parent": municipality_province[municipality]}
        if boundaries:
            area["geojson"] = geojson(gpkg_geometry(blob), tolerance)
        areas.append(area)
    return areas


def render(areas, sources, tolerance, boundaries):
    by = {(a["level"], a["code"]): a for a in areas}
    gebiedsindelingen, pc4_name, pc6_name = sources
    boundary_note = (f"// Boundaries are simplified (PC4 {tolerance:g} m, provinces {tolerance * 4:g} m, country {tolerance * 8:g} m),\n"
                     "// converted to WGS84 and added as GeoJSON with the location-boundary-geojson extension.\n"
                     if boundaries else "")
    pc4_count = sum(a["level"] == "pc4" for a in areas)
    province_count = sum(a["level"] == "provincie" for a in areas)
    lines = [f"""// ----------------------------------------------------------------
// Coverage areas: one Bundle (type collection) with the Location hierarchy country → province → PC4
//
// Generated by publication/coverage-areas/generate.py; do not edit manually.
// Provinces: CBS Gebiedsindelingen ({gebiedsindelingen}). Postal-code areas (PC4): CBS {pc4_name};
// each PC4 area is part of the province of the municipality where most of its addresses are
// (CBS {pc6_name}).
{boundary_note}// These are the actual coverage areas of this guide (not examples). Location ids are UUIDv5 values
// derived from the CBS codes; the Bundle entries have fullUrl {BASE_URL}/Location/[id], so references
// such as Location.partOf and HealthcareService.coverageArea (Location/[id]) resolve to these entries.
// They are plain FHIR Location resources (not NlGfLocation, which targets physical care locations).
// ----------------------------------------------------------------

Instance: {BUNDLE_ID}
InstanceOf: Bundle
Usage: #definition
Title: "Coverage areas"
Description: "The coverage areas of this guide as Location resources: the Netherlands, its {province_count} provinces and all {pc4_count} postal-code areas (PC4), linked via Location.partOf and derived from CBS open data. Each area has an identifier with system {IDENTIFIER_SYSTEM} (e.g. NL, PV-Gelderland or PC4-1013)."
* type = #collection"""]
    for a in areas:
        location_id = area_id(a["level"], a["code"])
        lines += [f'* entry[+].fullUrl = "{BASE_URL}/Location/{location_id}"', f"* entry[=].resource = {instance_name(location_id)}"]

    for a in areas:
        location_id = area_id(a["level"], a["code"])
        lines += ["", f"Instance: {instance_name(location_id)}", "InstanceOf: Location", "Usage: #inline", f'* id = "{location_id}"',
                  f'* identifier.system = "{IDENTIFIER_SYSTEM}"', f'* identifier.value = "{identifier_value(a)}"', "* status = #active"]
        if a["level"] == "land":
            lines += [f'* name = "{a["name"]}"', '* alias = "The Netherlands"',
                      f'* description = "Coverage area: country The Netherlands ({a["code"]})"',
                      '* physicalType = $location-physical-type#jdn "Jurisdiction"', f'* address.country = "{a["code"]}"']
        elif a["level"] == "provincie":
            lines += [f'* name = "{a["name"]}"', f'* description = "Coverage area: province {a["name"]} (CBS code {a["code"]})"',
                      '* physicalType = $location-physical-type#jdn "Jurisdiction"',
                      f"* partOf = Reference(Location/{area_id('land', a['parent'])})",
                      f'* address.state = "{a["name"]}"', '* address.country = "NL"']
        else:
            province = by[("provincie", a["parent"])]
            lines += [f'* name = "{a["code"]}"', f'* description = "Coverage area: postal-code area (PC4) {a["code"]}"',
                      '* physicalType = $location-physical-type#area "Area"',
                      f"* partOf = Reference(Location/{area_id('provincie', province['code'])})",
                      f'* address.postalCode = "{a["code"]}"', f'* address.state = "{province["name"]}"', '* address.country = "NL"']
        if "geojson" in a:
            data = base64.b64encode(a["geojson"].encode("utf-8")).decode("ascii")
            lines += ["* extension[0].url = \"http://hl7.org/fhir/StructureDefinition/location-boundary-geojson\"",
                      "* extension[0].valueAttachment.contentType = #application/geo+json",
                      f'* extension[0].valueAttachment.data = "{data}"']
    return "\n".join(lines) + "\n"


def report_changes(output, areas):
    """Print added and removed areas, and warn about references to removed areas in other FSH files."""
    previous = set()
    if output.exists():
        text = output.read_text(encoding="utf-8")
        previous = set(re.findall(r'^\* id = "([0-9a-f-]{36})"', text, re.M)) | set(re.findall(r"^Instance: ([0-9a-f-]{36})$", text, re.M))
    current = {area_id(a["level"], a["code"]): a for a in areas}
    added = [a for i, a in current.items() if i not in previous]
    removed = previous - set(current)
    print(f"areas: {len(current)} ({sum(a['level'] == 'pc4' for a in areas)} PC4), added {len(added)}, removed {len(removed)}")
    for a in added[:50]:
        print(f"  + {a['level']} {a['code']}")
    for path in sorted((REPO / "input").rglob("*.fsh")):
        if path.resolve() == output.resolve():
            continue
        text = path.read_text(encoding="utf-8")
        for removed_id in sorted(removed):
            if removed_id in text:
                print(f"  WARNING: {path.relative_to(REPO)} still references removed area Location/{removed_id}")
        if IDENTIFIER_SYSTEM in text:
            values = {identifier_value(a) for a in areas}
            for value in sorted(set(re.findall(r'identifier\.value = "(NL|PV-[^"]+|PC4-\d+)"', text)) - values):
                print(f"  WARNING: {path.relative_to(REPO)} references unknown coverage area {IDENTIFIER_SYSTEM}|{value}")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--gebiedsindelingen", required=True, type=Path, help="CBS cbsgebiedsindelingen<year>.gpkg")
    parser.add_argument("--pc4", required=True, help="CBS PC4 dataset zip: local path or https URL")
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT, help="FSH file to write")
    parser.add_argument("--boundaries", action="store_true",
                        help="add simplified GeoJSON boundaries (location-boundary-geojson); requires shapely and pyproj")
    parser.add_argument("--tolerance", type=float, default=25,
                        help="boundary simplification in metres for PC4; provinces 4x, country 8x")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        pc4_gpkg, pc6_rows, (pc4_name, pc6_name) = open_pc4_zip(args.pc4, Path(tmp))
        areas = load_areas(args.gebiedsindelingen, pc4_gpkg, pc6_rows, args.tolerance, args.boundaries)
    report_changes(args.output, areas)
    sources = (args.gebiedsindelingen.name, pc4_name, pc6_name)
    args.output.write_text(render(areas, sources, args.tolerance, args.boundaries), encoding="utf-8")
    print(f"written {args.output} ({args.output.stat().st_size / 1e6:.1f} MB)")


if __name__ == "__main__":
    main()
