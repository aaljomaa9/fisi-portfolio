# Automated Backup System

Creates a timestamped directory copy and verifies copied file count.

Run: .\backup.ps1 -Source 'C:\Lab\Documents' -Destination 'D:\LabBackups'

PowerShell 5.1+. Test on sample data first. File-count verification is basic; improve with SHA-256 comparison, retention, logging and scheduled execution. Same-disk backup is not disaster recovery.