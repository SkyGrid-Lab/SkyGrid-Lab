"""Read-only Govee observations and persistent five-minute history."""
import datetime, json, math, os, time, urllib.request, uuid

ROOT = '/opt/skygrid-operations'
STATE = '/var/lib/skygrid-govee'
API = 'https://openapi.api.govee.com/router/api/v1/'

def collect():
    now = datetime.datetime.now(datetime.timezone.utc)
    try:
        key = json.load(open(ROOT + '/govee.json'))['api_key']
        def query(path, payload=None):
            body = None if payload is None else json.dumps(payload).encode()
            request = urllib.request.Request(API + path, data=body, headers={
                'Govee-API-Key': key, 'Content-Type': 'application/json'})
            with urllib.request.urlopen(request, timeout=12) as response:
                result = json.load(response)
            if result.get('code') != 200:
                raise RuntimeError('Govee response rejected')
            return result
        cache = STATE + '/govee-devices.json'
        if not os.path.exists(cache) or time.time() - os.stat(cache).st_mtime > 3600:
            devices = [d for d in query('user/devices')['data'] if
                       {'sensorTemperature', 'sensorHumidity'}.issubset(
                           {c['instance'] for c in d.get('capabilities', [])})]
            with open(cache, 'w') as f: json.dump(devices, f)
            os.chmod(cache, 0o600)
        else:
            devices = json.load(open(cache))
        history_file = STATE + '/govee-history.json'
        history = json.load(open(history_file)) if os.path.exists(history_file) else {}
        rows = []
        for device in sorted(devices, key=lambda d: d['deviceName']):
            row = {'name': device['deviceName'], 'model': device['sku'],
                   'online': False, 'temperatureF': None, 'humidityPercent': None}
            try:
                result = query('device/state', {'requestId': str(uuid.uuid4()),
                               'payload': {'sku': device['sku'], 'device': device['device']}})
                values = {c['instance']: c.get('state', {}).get('value') for c in result['payload']['capabilities']}
                row['online'] = values.get('online') is True
                for field, instance in [('temperatureF', 'sensorTemperature'), ('humidityPercent', 'sensorHumidity')]:
                    value = values.get(instance)
                    if isinstance(value, (int, float)) and not isinstance(value, bool) and math.isfinite(value):
                        row[field] = value
                if not row['online']:
                    row['temperatureF'] = row['humidityPercent'] = None
            except Exception:
                row['error'] = 'Device readings unavailable'
            points = history.get(device['device'], [])
            points = [p for p in points if p['epoch'] > now.timestamp() - 7 * 86400]
            if row['online'] and row['temperatureF'] is not None and row['humidityPercent'] is not None:
                if not points or now.timestamp() - points[-1]['epoch'] >= 300:
                    points.append({'epoch': int(now.timestamp()), 'at': now.isoformat(),
                                   'temperatureF': row['temperatureF'], 'humidityPercent': row['humidityPercent']})
            history[device['device']] = points
            row['history'] = [{k: v for k, v in p.items() if k != 'epoch'}
                              for p in points if p['epoch'] > now.timestamp() - 86400]
            rows.append(row)
        temp = history_file + '.tmp'
        with open(temp, 'w') as f: json.dump(history, f)
        os.chmod(temp, 0o600)
        os.replace(temp, history_file)
        return {'state': 'connected', 'observedUtc': now.isoformat(), 'devices': rows,
                'sampleIntervalSeconds': 300, 'historyHours': 24}
    except Exception:
        return {'state': 'unavailable', 'observedUtc': now.isoformat(),
                'error': 'Govee readings unavailable', 'devices': []}

