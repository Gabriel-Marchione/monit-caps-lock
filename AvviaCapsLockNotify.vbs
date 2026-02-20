Set shell = CreateObject("WScript.Shell")
' Aggiunto Bypass per ignorare le restrizioni di esecuzione script
shell.Run "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File ""C:\Users\marchiog\Documents\Scripts\CapsLockNotify\CapsLockNotify.ps1""", 0