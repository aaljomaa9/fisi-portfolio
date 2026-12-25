#!/usr/bin/env python3
"""Small, dependency-free network diagnostic toolkit."""
import argparse, json, socket, subprocess, platform, time
from datetime import datetime, timezone

def dns_lookup(host):
    started = time.perf_counter()
    try:
        records = sorted({item[4][0] for item in socket.getaddrinfo(host, None)})
        return {"ok": True, "addresses": records, "duration_ms": round((time.perf_counter()-started)*1000, 2)}
    except socket.gaierror as exc:
        return {"ok": False, "error": str(exc)}

def tcp_check(host, port, timeout):
    started = time.perf_counter()
    try:
        with socket.create_connection((host, port), timeout=timeout):
            return {"ok": True, "duration_ms": round((time.perf_counter()-started)*1000, 2)}
    except OSError as exc:
        return {"ok": False, "error": str(exc)}

def ping(host, count, timeout):
    flag = "-n" if platform.system().lower() == "windows" else "-c"
    cmd = ["ping", flag, str(count), host]
    try:
        result = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout+2, check=False)
        return {"ok": result.returncode == 0, "output": (result.stdout or result.stderr).strip()[-1500:]}
    except (OSError, subprocess.TimeoutExpired) as exc:
        return {"ok": False, "error": str(exc)}

def main():
    parser = argparse.ArgumentParser(description="DNS, ICMP and TCP diagnostics")
    parser.add_argument("host", help="Hostname or IP address")
    parser.add_argument("--port", type=int, help="Optional TCP port to test")
    parser.add_argument("--count", type=int, default=3)
    parser.add_argument("--timeout", type=float, default=3.0)
    parser.add_argument("--json", dest="json_path", help="Write results to JSON file")
    args = parser.parse_args()
    if not 1 <= args.count <= 10 or not 0.1 <= args.timeout <= 30:
        parser.error("count must be 1..10 and timeout 0.1..30 seconds")
    report = {"target": args.host, "timestamp_utc": datetime.now(timezone.utc).isoformat(),
              "dns": dns_lookup(args.host), "ping": ping(args.host, args.count, args.timeout)}
    if args.port is not None:
        if not 1 <= args.port <= 65535: parser.error("port must be 1..65535")
        report["tcp"] = tcp_check(args.host, args.port, args.timeout)
    print(json.dumps(report, indent=2))
    if args.json_path:
        with open(args.json_path, "w", encoding="utf-8") as file: json.dump(report, file, indent=2)

if __name__ == "__main__": main()
