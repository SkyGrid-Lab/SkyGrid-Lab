#!/usr/bin/env python3
"""Build a small Joliet ISO used to seed unattended Windows installations."""

from __future__ import annotations

import argparse
from pathlib import Path

import pycdlib


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--answer", required=True, type=Path)
    parser.add_argument("--bootstrap", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()

    for source in (args.answer, args.bootstrap):
        if not source.is_file():
            raise FileNotFoundError(source)

    args.output.parent.mkdir(parents=True, exist_ok=True)
    iso = pycdlib.PyCdlib()
    iso.new(interchange_level=3, joliet=3, vol_ident="SKYGRID_SEED")
    iso.add_file(
        str(args.answer),
        iso_path="/AUTOUNAT.XML;1",
        joliet_path="/Autounattend.xml",
    )
    iso.add_file(
        str(args.bootstrap),
        iso_path="/BOOTSTRP.PS1;1",
        joliet_path="/Bootstrap.ps1",
    )
    iso.write(str(args.output))
    iso.close()


if __name__ == "__main__":
    main()
