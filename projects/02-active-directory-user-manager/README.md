# Active Directory User Manager

CSV-basierter Import deaktivierter AD-Benutzer; Vorschau ist Standard.

CSV-Spalten: GivenName,Surname,SamAccountName,UserPrincipalName

Start in einer isolierten Testdomäne: .\import-users.ps1 -CsvPath .\users.csv -TargetOu 'OU=Lab,DC=example,DC=local'. Erst nach Prüfung mit -Apply -WhatIf simulieren und anschließend bewusst bestätigen. Requires RSAT ActiveDirectory. Accounts werden disabled erstellt. Niemals in Produktion testen.