#!/usr/bin/env python3
"""Minimal local IT helpdesk ticket tracker using only Python's standard library."""
import argparse, sqlite3
from datetime import datetime, timezone
from pathlib import Path

DB = Path(__file__).with_name("helpdesk.sqlite3")
def connect():
    db = sqlite3.connect(DB)
    db.execute("""CREATE TABLE IF NOT EXISTS tickets (
        id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL,
        description TEXT NOT NULL, priority TEXT NOT NULL CHECK(priority IN ('low','medium','high')),
        status TEXT NOT NULL DEFAULT 'open' CHECK(status IN ('open','in_progress','closed')),
        created_at TEXT NOT NULL)""")
    return db

def main():
    p = argparse.ArgumentParser(description=__doc__)
    sub = p.add_subparsers(dest="cmd", required=True)
    add = sub.add_parser("add"); add.add_argument("title"); add.add_argument("description"); add.add_argument("--priority", choices=["low","medium","high"], default="medium")
    sub.add_parser("list")
    update = sub.add_parser("status"); update.add_argument("ticket_id", type=int); update.add_argument("value", choices=["open","in_progress","closed"])
    args = p.parse_args()
    with connect() as db:
        if args.cmd == "add":
            cur = db.execute("INSERT INTO tickets(title,description,priority,created_at) VALUES(?,?,?,?)",
                (args.title, args.description, args.priority, datetime.now(timezone.utc).isoformat()))
            print(f"Ticket #{cur.lastrowid} created.")
        elif args.cmd == "list":
            rows = db.execute("SELECT id,title,priority,status,created_at FROM tickets ORDER BY id DESC").fetchall()
            for row in rows: print(" | ".join(map(str,row)))
            if not rows: print("No tickets yet.")
        else:
            cur = db.execute("UPDATE tickets SET status=? WHERE id=?", (args.value,args.ticket_id))
            print("Updated." if cur.rowcount else "Ticket not found.")

if __name__ == "__main__": main()
