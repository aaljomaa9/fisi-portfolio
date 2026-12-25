# IT Helpdesk System

Local command-line ticket tracker backed by SQLite. Supports creating, listing and changing ticket status.

Create: python helpdesk.py add 'VPN access' 'Cannot connect' --priority high
List: python helpdesk.py list
Update: python helpdesk.py status 1 in_progress

Python 3.10+, standard library only. Learning prototype, not a production helpdesk: no authentication, web UI or audit log. Do not enter real personal data.