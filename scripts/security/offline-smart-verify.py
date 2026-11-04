"""Collect physical SSD SMART data from a Linux live boot. No erase operations.

Default: collect only. --start-short SERIAL starts ONE background short self-test.
All five known ESXi disks must be present, unmounted, and without holders.
Reports default to /run (RAM); copy them elsewhere before ending the live session.
"""
import argparse
import datetime
import json
import os
from pathlib import Path
import subprocess
import sys

SERIALS = {
    'S6PDNZ0RA17836Z',
    'PHYM816201EH1P9DGN',
    'PHYM8162006C1P9DGN',
    'PHYM816200CQ1P9DGN',
    'PHYM816200E61P9DGN',
}

def command(args):
    result = subprocess.run(args, capture_output=True, text=True, timeout=90)
    try:
        data = json.loads(result.stdout)
    except json.JSONDecodeError:
        raise RuntimeError('Non-JSON diagnostic response: ' + ' '.join(args))
    if result.returncode & 3:
        raise RuntimeError('Device access/command error: ' + ' '.join(args))
    return data

def check_unmounted(device):
    tree = command(['lsblk', '-J', '-o', 'PATH,MOUNTPOINTS', str(device)])
    def visit(node):
        if any(node.get('mountpoints') or []):
            raise RuntimeError('Refusing mounted device: ' + node['path'])
        name = Path(node['path']).resolve().name
        if any((Path('/sys/class/block') / name / 'holders').iterdir()):
            raise RuntimeError('Refusing device with active holders: ' + node['path'])
        for child in node.get('children', []):
            visit(child)
    for root in tree['blockdevices']:
        visit(root)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--start-short', choices=sorted(SERIALS))
    args = parser.parse_args()
    if os.geteuid() != 0:
        raise RuntimeError('Run as root from the physical host Linux live session')
    if Path('/sys/class/dmi/id/product_name').read_text().strip() != 'Precision 5820 Tower':
        raise RuntimeError('This is not the expected physical host')
    devices = {}
    for entry in Path('/sys/class/block').iterdir():
        if not entry.name.startswith('sd') or (entry / 'partition').exists():
            continue
        device = Path('/dev') / entry.name
        try:
            identity = command(['smartctl', '-i', '-j', str(device)])
        except RuntimeError:
            # A live-boot USB adapter may not expose ATA identity. Exact-serial
            # completeness is checked below before any self-test can start.
            continue
        serial = identity.get('serial_number', '').strip()
        if serial in SERIALS:
            if serial in devices:
                raise RuntimeError('Duplicate device serial')
            devices[serial] = device
    if set(devices) != SERIALS:
        raise RuntimeError('Expected five exact SSD serials; missing: ' + ', '.join(sorted(SERIALS-set(devices))))
    for device in devices.values():
        check_unmounted(device)
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ')
    output = Path('/run') / ('skygrid-drive-check-' + stamp)
    output.mkdir(mode=0o700)
    reports = {}
    for serial, device in sorted(devices.items()):
        data = command(['smartctl', '-x', '-j', str(device)])
        if data.get('serial_number', '').strip() != serial:
            raise RuntimeError('Device identity changed')
        (output / (serial + '.json')).write_text(json.dumps(data, indent=2))
        reports[serial] = data
        attributes = data.get('ata_smart_attributes', {}).get('table', [])
        print(json.dumps({'serial': serial, 'device': str(device),
                          'health': data.get('smart_status'),
                          'power_on_time': data.get('power_on_time'),
                          'attributes': [a for a in attributes if a['id'] in [5,9,177,187,197,199,232,233,241,242]]}))
    if args.start_short:
        serial = args.start_short
        if not reports[serial].get('ata_smart_data', {}).get('capabilities', {}).get('self_tests_supported'):
            raise RuntimeError('Drive does not report self-test support')
        status = reports[serial].get('ata_smart_data', {}).get('self_test', {}).get('status', {}).get('value')
        if status is not None and (status & 0xf0) == 0xf0:
            raise RuntimeError('A self-test is already in progress; no new test started')
        check_unmounted(devices[serial])
        started = command(['smartctl', '-t', 'short', '-j', str(devices[serial])])
        (output / (serial + '-short-test-start.json')).write_text(json.dumps(started, indent=2))
        print('ONE SHORT TEST STARTED:', serial)
        print('Wait the drive-reported polling interval, then rerun without --start-short to read the self-test log.')
    print('REPORT DIRECTORY (RAM):', output)

if __name__ == '__main__':
    try:
        main()
    except Exception as error:
        print('STOP:', error, file=sys.stderr)
        sys.exit(1)