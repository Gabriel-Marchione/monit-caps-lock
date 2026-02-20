# CapsLockNotify

Notifica visiva dello stato del Caps Lock su Windows con icona nella system tray.

## Funzionalità

- **Overlay visivo**: Mostra un banner in basso a destra quando Caps Lock è attivo
- **System Tray**: Icona nella barra delle applicazioni per controllo rapido
- **Notifiche colorate**: 
  - 🟠 Arancione quando Caps Lock è ON
  - 🟢 Verde quando Caps Lock viene disattivato (scompare dopo 1 secondo)
- **Avvio silenzioso**: Nessuna finestra visibile all'avvio

## Installazione

1. Clona o scarica il progetto
2. Modifica il percorso in `AvviaCapsLockNotify.vbs` con il tuo path assoluto
3. Crea un collegamento del file `.vbs`
4. Premi `Win + R`, digita `shell:startup` e premi Invio
5. Copia il collegamento nella cartella di avvio

## Utilizzo

Lo script si avvia automaticamente all'accensione del PC. Per chiuderlo:
- Tasto destro sull'icona nella system tray → **Chiudi Script**

## File

- `CapsLockNotify.ps1` - Script principale PowerShell
- `AvviaCapsLockNotify.vbs` - Launcher per esecuzione nascosta
- `logs/debug_caps.txt` - Log degli eventi

## Requisiti

- Windows con PowerShell
- Permessi di esecuzione script (gestiti automaticamente dal launcher)
