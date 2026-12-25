# Windows Server GPO Lab

Exports a read-only inventory of Group Policy Objects in the current lab domain.

Run: .\gpo-inventory.ps1 -OutputPath .\gpo-inventory.csv

Requires RSAT ActiveDirectory and GroupPolicy modules and read permissions. Does not create, link or modify policies. Practice changes only in a dedicated lab.