# Network Diagnostic Toolkit

Python CLI for DNS resolution, ICMP ping and optional TCP connectivity checks.

Start: python netdiag.py example.com --port 443 --count 2 --json result.json

Python 3.10+; ICMP may be blocked by policy or firewalls. A failed ping does not prove a host is down. Test only systems you are authorized to check.