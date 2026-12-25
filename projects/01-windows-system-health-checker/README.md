# Windows System Health Checker

**Ziel:** Inventarisiert Windows-Hardware, Betriebssystem, Laufzeit, Datenträger und speicherintensive Prozesse.

## Start
PowerShell öffnen und ausführen: .\health-check.ps1 -OutputPath .\report.json

Requires Windows PowerShell 5.1+ and CIM access. The script is read-only except for writing its JSON report. Lernziele: PowerShell-Parameter, CIM/WMI, Pipeline und JSON.