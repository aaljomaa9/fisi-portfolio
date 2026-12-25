# FISI Portfolio

Praktische IT-Projekte für die Umschulung **Fachinformatiker/in für Systemintegration (IHK)**.

Dieses Repository bündelt zwölf eigenständige Labs aus Windows-Administration, Linux, Netzwerken, Virtualisierung, Helpdesk, Monitoring, Backup und IT-Sicherheit. Jedes Projekt ist so angelegt, dass es lokal nachvollzogen und schrittweise erweitert werden kann.

## Projekte

| Nr. | Projekt | Technologien | Lernziel |
|---:|---|---|---|
| 01 | [Windows System Health Checker](projects/01-windows-system-health-checker/) | PowerShell | Systeminventar und Zustandsprüfung |
| 02 | [Active Directory User Manager](projects/02-active-directory-user-manager/) | PowerShell, AD DS | Benutzerverwaltung mit CSV |
| 03 | [Linux Server Monitor](projects/03-linux-server-monitor/) | Bash | Ressourcen- und Dienstestatus |
| 04 | [Network Diagnostic Toolkit](projects/04-network-diagnostic-toolkit/) | Python | DNS, Ping und TCP-Prüfungen |
| 05 | [Network Traffic Analyzer](projects/05-network-traffic-analyzer/) | Python, Scapy | PCAP-Auswertung |
| 06 | [Docker Service Deployment](projects/06-docker-service-deployment/) | Docker Compose | reproduzierbare Dienste |
| 07 | [IT Helpdesk System](projects/07-it-helpdesk-system/) | Python, SQLite | Tickets lokal verwalten |
| 08 | [Windows Server GPO Lab](projects/08-windows-server-gpo-lab/) | PowerShell, GPO | Gruppenrichtlinien dokumentieren |
| 09 | [Infrastructure Monitoring Lab](projects/09-infrastructure-monitoring-lab/) | Prometheus | Metriken sammeln und visualisieren |
| 10 | [Small Business Network Lab](projects/10-small-business-network-lab/) | Packet Tracer | Netzwerkdesign und IP-Planung |
| 11 | [Automated Backup System](projects/11-automated-backup-system/) | PowerShell | versionierte Datei-Backups |
| 12 | [IT Security Audit Toolkit](projects/12-it-security-audit-toolkit/) | PowerShell | lokale Sicherheits-Baseline |

## Voraussetzungen

- Windows 10/11 oder Linux (je nach Projekt)
- PowerShell 7 empfohlen; Windows-Projekte können teilweise Windows PowerShell 5.1 verwenden
- Python 3.10+
- Docker Desktop / Docker Engine für Projekt 06 und 09
- Administratorrechte nur dort, wo ausdrücklich erforderlich
- Active Directory- und GPO-Projekte ausschließlich in einer isolierten Test-VM bzw. Testdomäne ausführen

## Grundsätze

- Erst in einer Testumgebung ausführen, niemals ungeprüft auf Produktivsystemen.
- Keine echten Zugangsdaten, Kundendaten, IP-Adressen oder personenbezogenen Daten committen.
- Änderungen an AD, GPO oder Systemkonfiguration müssen vorab geprüft und freigegeben werden.
- Jedes Lab enthält einen nachvollziehbaren Startpunkt und soll mit Tests, Screenshots und einem kurzen Erfahrungsbericht ergänzt werden.

## Projektstatus

Die erste Portfolio-Grundlage und ausführbare Startversionen sind angelegt. Die Labs sind bewusst als Lernprojekte konzipiert: vor einem Bewerbungsgespräch sollten sie auf der eigenen Testumgebung ausgeführt, verstanden und mit eigenen Screenshots sowie Testergebnissen ergänzt werden.

## Autor

FISI Learning Portfolio · Hamburg · 2026
