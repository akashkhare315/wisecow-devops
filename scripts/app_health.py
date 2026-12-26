#!/usr/bin/env python3
# Usage: python3 app_health.py <url> [certificate]
import ssl
import sys
import urllib.error
import urllib.request

if len(sys.argv) < 2:
    print("Usage: python3 app_health.py <url> [certificate]")
    sys.exit(1)

url = sys.argv[1]
cert = sys.argv[2] if len(sys.argv) > 2 else None

try:
    context = ssl.create_default_context(cafile=cert)
    response = urllib.request.urlopen(url, timeout=5, context=context)
    print(f"{url} is UP (status {response.status})")
except urllib.error.HTTPError as e:
    print(f"{url} is DOWN (status {e.code})")
    sys.exit(1)
except Exception as e:
    print(f"{url} is DOWN ({e})")
    sys.exit(1)
