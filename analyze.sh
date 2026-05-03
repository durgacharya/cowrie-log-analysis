cat "$LOGDIR"/cowrie.json.* | python3 -c '
import sys, json, signal
signal.signal(signal.SIGPIPE, signal.SIG_DFL)
patterns = ["ifconfig", "uname", "whoami", "id", "netstat", "ps", "free"]
for line in sys.stdin:
    try:
        e = json.loads(line)
        cmd = e.get("input", "")
        if any(p in cmd for p in patterns):
            print(e.get("timestamp",""), e.get("src_ip",""), cmd)
    except Exception:
        pass

