#!/bin/bash

if [ -z "$1" ]; then
echo "usage: ./analyze.sh <log_directory>"
exit 1
fi

LOGDIR="$1"

echo "=== Top Attacker IPs ==="
cat "$LOGDIR"/cowrie.json.* | python3 -c '
import sys, json
from collections import Counter
ips = Counter()
for line in sys.stdin:
    try:
        e = json.loads(line)
        ip = e.get("src_ip")
        if ip:
            ips[ip] += 1
    except:
        pass
for ip, count in ips.most_common(10):
    print(count, ip)
'

echo ""
echo "=== Suspicious Activity Summary ==="
cat "$LOGDIR"/cowrie.json.* | python3 -c '
import sys, json
from collections import Counter
patterns = ["wget", "curl", "chmod", "/tmp", "rm -rf", "iptables"]
counts = Counter()
for line in sys.stdin:
    try:
        e = json.loads(line)
        cmd = e.get("input", "")
        if any(p in cmd for p in patterns):
            counts[cmd] += 1
    except:
        pass
for cmd, count in counts.most_common(10):
    print(count, cmd)
'
