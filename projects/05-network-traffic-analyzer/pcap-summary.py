#!/usr/bin/env python3
"""Summarize a PCAP file. Install dependency: python -m pip install scapy."""
import argparse, json
from collections import Counter
from scapy.all import rdpcap, IP, IPv6, TCP, UDP, DNS

def summarize(path):
    packets = rdpcap(path)
    protocols, sources, destinations, ports = Counter(), Counter(), Counter(), Counter()
    total_bytes = 0
    for packet in packets:
        total_bytes += len(packet)
        if IP in packet:
            sources[packet[IP].src] += 1; destinations[packet[IP].dst] += 1
        elif IPv6 in packet:
            sources[packet[IPv6].src] += 1; destinations[packet[IPv6].dst] += 1
        if TCP in packet:
            protocols["TCP"] += 1; ports[str(packet[TCP].dport)] += 1
        elif UDP in packet:
            protocols["UDP"] += 1; ports[str(packet[UDP].dport)] += 1
        elif DNS in packet: protocols["DNS"] += 1
        else: protocols["Other"] += 1
    return {"file": path, "packets": len(packets), "total_bytes": total_bytes,
            "protocols": protocols.most_common(), "top_sources": sources.most_common(10),
            "top_destinations": destinations.most_common(10), "top_destination_ports": ports.most_common(10)}

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pcap", help="Existing PCAP/PCAPNG capture file")
    parser.add_argument("--json", help="Optional output JSON path")
    args = parser.parse_args()
    result = summarize(args.pcap)
    output = json.dumps(result, indent=2)
    print(output)
    if args.json:
        with open(args.json, "w", encoding="utf-8") as f: f.write(output + "\n")
