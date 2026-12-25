# Network Traffic Analyzer

Summarizes an existing PCAP/PCAPNG capture using Scapy: packet count, bytes, protocols, IP addresses and destination ports.

Install: python -m pip install scapy
Run: python pcap-summary.py sample.pcap --json summary.json

Use captures from your own lab. PCAP files may contain credentials or personal data; do not commit real traffic. File analysis only; no live sniffing.