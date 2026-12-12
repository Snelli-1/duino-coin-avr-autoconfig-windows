<img width="1536" height="1024" alt="image" src="https://github.com/user-attachments/assets/1b41177d-ba48-4893-833c-4f12d2bb7e0d" />


<a id="top"></a>

# Duino-Coin AVR AutoConfig for Windows

> Beginner-friendly automatic COM-port configuration and stable launcher for Duino-Coin AVR Miner 4.3.

## Language navigation

[🇬🇧 English](#english) · [🇩🇪 Deutsch](#deutsch) · [🇭🇺 Magyar](#magyar)

---

<a id="english"></a>

# 🇬🇧 English

[⬆ Back to language navigation](#top) · [🇩🇪 Go to German](#deutsch) · [🇭🇺 Go to Hungarian](#magyar)

## Overview

Duino-Coin AVR AutoConfig is a portable Windows helper designed to make initial setup easier for beginners and improve miner availability.

The tool:

1. lists active Windows serial ports;
2. excludes Bluetooth serial links;
3. sorts the remaining ports by COM number;
4. generates `Duino-Coin AVR Miner 4.3/Settings.cfg` dynamically;
5. creates sequential identifiers from `1` to `N`;
6. creates a timestamped backup of an existing configuration;
7. starts `Duino_AVR_Miner_restarter_v1_1.exe` by default.

## Security and distribution notice

This repository does **not** include Duino-Coin EXE or DLL files. Download the official Duino-Coin Windows package separately.

Never publish your personal:

- `Setup_Settings.txt`;
- `Settings.cfg`;
- Duino-Coin username;
- mining key;
- EXE or DLL files;
- configuration backup files.

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1 or newer
- Installed USB serial drivers
- Official Duino-Coin AVR Miner 4.3 Windows package
- `Duino_AVR_Miner_restarter_v1_1.exe` in the package root when using the default launcher

## Installation

1. Download or clone this repository.
2. Create a folder named `V2` in the official `Duino-Coin_4.3_windows` package root and copy the contents of this repository folder into it, alongside the miner folder and launcher EXE.
3. Open the prefilled `V2\Setup_Settings.txt`. Edit only `username` and `mining_key`; leave the other rows in place.
4. Connect the AVR boards and close all currently running AVR Miner instances.
5. Run `V2\Start-AVR-Miner.bat`. After a successful first run, it creates `Start AVR Miner.lnk` in the package root for one-click updates and startup.

If `Setup_Settings.txt` is missing, the launcher creates it from `Setup_Settings.example.txt` and stops so you can edit the username and mining key before running it again.

**Legacy versions (before V2):** create `Setup_Settings.txt` by renaming `Setup_Settings.example.txt`. For those older versions, remove rows you do not want that updater to overwrite. Do not remove rows from the V2 settings file.

## Expected folder structure

```text
Duino-Coin_4.3_windows\
├── V2\
│   ├── Start-AVR-Miner.bat
│   ├── Create-AVR-Miner-Shortcut.ps1
│   ├── Update-DuinoPorts.ps1
│   ├── Setup_Settings.example.txt
│   └── Setup_Settings.txt
├── Duino_AVR_Miner_restarter_v1_1.exe
├── Start AVR Miner.lnk (created by the launcher)
└── Duino-Coin AVR Miner 4.3\
    ├── Settings.cfg (created or updated by V2)
    └── Translations.json
```

The `V2` folder can be moved with the package. `Settings.cfg` is created automatically if it does not exist; the official miner folder must already be present. The shortcut stores an absolute path, so if you move the package later, run `V2\Start-AVR-Miner.bat` once to refresh it.

The shortcut uses the built-in Windows Command Prompt icon. It is a familiar system icon, not proof that a file is safe or officially endorsed.

## Configuration example

```ini
username=YOUR_DUINO_USERNAME
donate=1
language=english
debug=n
soc_timeout=10
avr_timeout=10
discord_presence=y
periodic_report=300
mining_key=None
miner_exe=Duino_AVR_Miner_restarter_v1_1.exe
```

### Configuration values

- `username`: your Duino-Coin username;
- `donate`: developer donation level from `0` to `5`;
- `language`: AVR Miner interface language;
- `debug`: debug mode, `y` or `n`;
- `soc_timeout`: network timeout in seconds;
- `avr_timeout`: serial communication timeout in seconds;
- `discord_presence`: Discord Rich Presence, `y` or `n`;
- `periodic_report`: report interval in seconds;
- `mining_key`: use `None` when the account has no mining key;
- `miner_exe`: exact filename of the launcher to start.

Enter the original mining key in `Setup_Settings.txt`, not a Base64 value. The updater Base64-encodes it when writing `Settings.cfg`, as expected by the AVR Miner. Base64 is reversible encoding, not encryption, so it does not protect the key from someone who can read the config file.

The generated `Settings.cfg` is UTF-8 without a BOM and uses Windows CRLF (`\r\n`) on every line, including the final line.

If `mining_key` is empty, the updater writes:

```ini
mining_key = None
```

## Dynamic configuration

The following values are generated automatically and should not be entered manually:

```ini
avrport = COM7,COM8,COM9,COM10
identifier = 1,2,3,4
```

The number of identifiers always matches the number of detected serial ports.

For example, if nine suitable serial ports are detected:

```ini
identifier = 1,2,3,4,5,6,7,8,9
```

## Serial-port detection

The updater collects active Windows serial ports from:

1. `Win32_SerialPort`;
2. `Win32_PnPEntity`;
3. `HKEY_LOCAL_MACHINE\HARDWARE\DEVICEMAP\SERIALCOMM`.

Bluetooth serial links are excluded automatically.

The remaining ports are sorted numerically:

```text
COM7
COM8
COM9
COM10
COM16
```

The serial-port list alone cannot always prove that a connected device is an LGT8F328P board. Disconnect unrelated USB serial devices before running the updater.

## Default stability launcher

The default launcher is:

```ini
miner_exe=Duino_AVR_Miner_restarter_v1_1.exe
```

The restarter can improve availability when the miner closes, freezes, or loses its connection.

If `miner_exe` is missing, empty, or set to `ask`, the updater uses the restarter as the default launcher.

To use another executable, enter its exact filename:

```ini
miner_exe=AVR_Miner.exe
```

The selected EXE must be located directly in the `Duino-Coin_4.3_windows` root folder.

## Backup and recovery

Before replacing an existing `Settings.cfg`, the updater creates a timestamped backup:

```text
Settings.cfg.20261117_164743.bak
```

If writing the new configuration fails, the updater attempts to restore the previous configuration.

## Troubleshooting

### No serial ports found

Check:

- Windows Device Manager;
- the USB cable;
- the USB hub;
- the USB serial driver;
- whether the board appears under **Ports (COM & LPT)**.

### Wrong ports included

Disconnect unrelated USB serial devices before running the BAT file.

Bluetooth serial ports should be excluded automatically.

### Launcher not found

Verify the exact `miner_exe` filename:

```ini
miner_exe=Duino_AVR_Miner_restarter_v1_1.exe
```

The EXE must be in the root folder.

### PowerShell policy error

The BAT file uses:

```powershell
-ExecutionPolicy Bypass
```

This applies only to the launched PowerShell process and does not permanently modify the Windows execution policy.

### Settings file not found

The V2 updater creates `Settings.cfg` automatically. Confirm that the official miner folder exists beside `V2`:

```text
Duino-Coin AVR Miner 4.3\
```

You do not need to start the official AVR Miner just to create `Settings.cfg`.

## Project files

- [Configuration template](Setup_Settings.example.txt)
- [PowerShell updater](Update-DuinoPorts.ps1)
- [Windows launcher](Start-AVR-Miner.bat)
- [Shortcut helper](Create-AVR-Miner-Shortcut.ps1)
- [Security policy](SECURITY.md)
- [Contributing guide](CONTRIBUTING.md)
- [Changelog](CHANGELOG.md)
- [MIT License](LICENSE)

## Disclaimer

This is an independent community helper and not an official Duino-Coin release.

Duino-Coin and related components belong to their respective owners. The repository distributes only the community-created automation scripts and documentation.

## License

The scripts in this repository are provided under the MIT License. See [LICENSE](LICENSE).

[⬆ Back to language navigation](#top)

---

<a id="deutsch"></a>

# 🇩🇪 Deutsch

[⬆ Zurück zur Sprachauswahl](#top) · [🇬🇧 Zu Englisch](#english) · [🇭🇺 Zu Ungarisch](#magyar)

## Übersicht

Duino-Coin AVR AutoConfig ist ein portables Windows-Hilfsprogramm, das Einsteigern die Einrichtung erleichtert und die Verfügbarkeit des Miners verbessern kann.

Das Programm:

1. listet aktive serielle Windows-Ports auf;
2. schließt serielle Bluetooth-Verbindungen aus;
3. sortiert die übrigen Ports nach COM-Nummer;
4. erzeugt `Duino-Coin AVR Miner 4.3/Settings.cfg` dynamisch;
5. erstellt fortlaufende Kennungen von `1` bis `N`;
6. erstellt eine Sicherung der vorhandenen Konfiguration mit Zeitstempel;
7. startet standardmäßig `Duino_AVR_Miner_restarter_v1_1.exe`.

## Sicherheits- und Verteilungshinweis

Dieses Repository enthält **keine** Duino-Coin-EXE- oder DLL-Dateien. Lade das offizielle Duino-Coin-Windows-Paket separat herunter.

Veröffentliche niemals:

- deine persönliche `Setup_Settings.txt`;
- deine `Settings.cfg`;
- deinen Duino-Coin-Benutzernamen;
- deinen Mining Key;
- EXE- oder DLL-Dateien;
- Sicherungskopien der Konfiguration.

## Voraussetzungen

- Windows 10 oder Windows 11
- Windows PowerShell 5.1 oder neuer
- Installierte USB-Seriell-Treiber
- Offizielles Duino-Coin AVR Miner 4.3 Windows-Paket
- `Duino_AVR_Miner_restarter_v1_1.exe` im Stammordner bei Verwendung des Standard-Starters

## Installation

1. Lade dieses Repository herunter oder klone es.
2. Erstelle im Stammordner des offiziellen Pakets `Duino-Coin_4.3_windows` einen Ordner namens `V2` und kopiere den Inhalt dieses Repository-Ordners hinein, neben den Miner-Ordner und die Launcher-EXE.
3. Öffne die vorausgefüllte Datei `V2\Setup_Settings.txt`. Ändere nur `username` und `mining_key`; die übrigen Zeilen müssen erhalten bleiben.
4. Schließe die AVR-Boards an und beende alle laufenden AVR-Miner-Instanzen.
5. Starte `V2\Start-AVR-Miner.bat`. Nach einem erfolgreichen ersten Start erstellt das Programm `Start AVR Miner.lnk` im Paket-Stammordner für künftige Ein-Klick-Starts.

Falls `Setup_Settings.txt` fehlt, erstellt der Starter die Datei aus `Setup_Settings.example.txt` und beendet sich. Trage dann Benutzername und Mining Key ein und starte ihn erneut.

**Ältere Versionen (vor V2):** Benenne `Setup_Settings.example.txt` in `Setup_Settings.txt` um. Bei diesen älteren Versionen kannst du Zeilen entfernen, die der Updater nicht überschreiben soll. Entferne keine Zeilen aus der V2-Einstellungsdatei.

## Erwartete Ordnerstruktur

```text
Duino-Coin_4.3_windows\
├── V2\
│   ├── Start-AVR-Miner.bat
│   ├── Create-AVR-Miner-Shortcut.ps1
│   ├── Update-DuinoPorts.ps1
│   ├── Setup_Settings.example.txt
│   └── Setup_Settings.txt
├── Duino_AVR_Miner_restarter_v1_1.exe
├── Start AVR Miner.lnk (wird vom Starter erstellt)
└── Duino-Coin AVR Miner 4.3\
    ├── Settings.cfg (wird von V2 erstellt oder aktualisiert)
    └── Translations.json
```

Der Ordner `V2` kann mit dem Paket verschoben werden. `Settings.cfg` wird bei Bedarf automatisch erstellt; der offizielle Miner-Ordner muss bereits vorhanden sein. Die Verknüpfung speichert einen absoluten Pfad. Wenn du das Paket später verschiebst, starte `V2\Start-AVR-Miner.bat` einmal, um sie zu aktualisieren.

Die Verknüpfung verwendet das integrierte Windows-Eingabeaufforderungssymbol. Es ist ein bekanntes Windows-Symbol, aber kein Sicherheits- oder Echtheitsnachweis.

## Konfigurationsbeispiel

```ini
username=YOUR_DUINO_USERNAME
donate=1
language=english
debug=n
soc_timeout=10
avr_timeout=10
discord_presence=y
periodic_report=300
mining_key=None
miner_exe=Duino_AVR_Miner_restarter_v1_1.exe
```

### Konfigurationswerte

- `username`: dein Duino-Coin-Benutzername;
- `donate`: Spendenstufe von `0` bis `5`;
- `language`: Sprache der AVR-Miner-Oberfläche;
- `debug`: Debug-Modus, `y` oder `n`;
- `soc_timeout`: Netzwerk-Zeitüberschreitung in Sekunden;
- `avr_timeout`: Zeitüberschreitung der seriellen Kommunikation in Sekunden;
- `discord_presence`: Discord Rich Presence, `y` oder `n`;
- `periodic_report`: Berichtsintervall in Sekunden;
- `mining_key`: verwende `None`, wenn das Konto keinen Mining Key besitzt;
- `miner_exe`: exakter Dateiname des zu startenden Programms.

Trage den ursprünglichen Mining Key in `Setup_Settings.txt` ein, keinen Base64-Wert. Das Programm codiert ihn beim Schreiben in `Settings.cfg` mit Base64, wie es der AVR Miner erwartet. Base64 ist eine umkehrbare Codierung und keine Verschlüsselung; sie schützt den Key nicht vor Personen, die die Konfigurationsdatei lesen können.

Die erzeugte `Settings.cfg` ist UTF-8 ohne BOM und verwendet in jeder Zeile Windows-CRLF (`\r\n`), auch am Dateiende.

Wenn `mining_key` leer ist, schreibt das Programm:

```ini
mining_key = None
```

## Dynamische Konfiguration

Die folgenden Werte werden automatisch erzeugt und müssen nicht manuell eingegeben werden:

```ini
avrport = COM7,COM8,COM9,COM10
identifier = 1,2,3,4
```

Die Anzahl der Kennungen entspricht immer der Anzahl der erkannten seriellen Ports.

Wenn beispielsweise neun geeignete Ports erkannt werden:

```ini
identifier = 1,2,3,4,5,6,7,8,9
```

## Erkennung serieller Ports

Das Programm sammelt aktive serielle Windows-Ports aus:

1. `Win32_SerialPort`;
2. `Win32_PnPEntity`;
3. `HKEY_LOCAL_MACHINE\HARDWARE\DEVICEMAP\SERIALCOMM`.

Serielle Bluetooth-Verbindungen werden automatisch ausgeschlossen.

Die verbleibenden Ports werden numerisch sortiert:

```text
COM7
COM8
COM9
COM10
COM16
```

Anhand der Portliste allein kann nicht immer sicher festgestellt werden, ob hinter einem Port ein LGT8F328P-Board angeschlossen ist. Trenne andere USB-Seriell-Geräte, bevor das Programm ausgeführt wird.

## Standard-Stabilitätsstarter

Der Standard-Starter ist:

```ini
miner_exe=Duino_AVR_Miner_restarter_v1_1.exe
```

Der Restarter kann die Verfügbarkeit verbessern, wenn der Miner beendet wird, nicht mehr reagiert oder die Verbindung verliert.

Wenn `miner_exe` fehlt, leer ist oder auf `ask` gesetzt wurde, verwendet das Programm automatisch den Restarter.

Für einen anderen Starter muss der exakte Dateiname angegeben werden:

```ini
miner_exe=AVR_Miner.exe
```

Die ausgewählte EXE muss sich direkt im Stammordner `Duino-Coin_4.3_windows` befinden.

## Sicherung und Wiederherstellung

Vor dem Ersetzen einer vorhandenen `Settings.cfg` wird eine Sicherung mit Zeitstempel erstellt:

```text
Settings.cfg.20261117_164743.bak
```

Wenn das Schreiben der neuen Konfiguration fehlschlägt, versucht das Programm, die bisherige Konfiguration wiederherzustellen.

## Fehlerbehebung

### Keine seriellen Ports gefunden

Prüfe:

- den Windows-Geräte-Manager;
- das USB-Kabel;
- den USB-Hub;
- den USB-Seriell-Treiber;
- ob das Board unter **Anschlüsse (COM & LPT)** angezeigt wird.

### Falsche Ports enthalten

Trenne andere USB-Seriell-Geräte, bevor die BAT-Datei gestartet wird.

Serielle Bluetooth-Ports sollten automatisch ausgeschlossen werden.

### Starter nicht gefunden

Prüfe den exakten Wert von `miner_exe`:

```ini
miner_exe=Duino_AVR_Miner_restarter_v1_1.exe
```

Die EXE-Datei muss sich im Stammordner befinden.

### PowerShell-Richtlinienfehler

Die BAT-Datei verwendet:

```powershell
-ExecutionPolicy Bypass
```

Diese Einstellung gilt nur für den gestarteten PowerShell-Prozess und ändert die Windows-Ausführungsrichtlinie nicht dauerhaft.

### Einstellungsdatei nicht gefunden

Der V2-Updater erstellt `Settings.cfg` automatisch. Prüfe, ob der offizielle Miner-Ordner neben `V2` vorhanden ist:

```text
Duino-Coin AVR Miner 4.3\
```

Du musst den offiziellen AVR Miner nicht zuerst starten, um `Settings.cfg` zu erstellen.

## Projektdateien

- [Konfigurationsvorlage](Setup_Settings.example.txt)
- [PowerShell-Aktualisierung](Update-DuinoPorts.ps1)
- [Windows-Starter](Start-AVR-Miner.bat)
- [Verknüpfungshilfe](Create-AVR-Miner-Shortcut.ps1)
- [Sicherheitsrichtlinie](SECURITY.md)
- [Leitfaden zur Mitarbeit](CONTRIBUTING.md)
- [Änderungsprotokoll](CHANGELOG.md)
- [MIT-Lizenz](LICENSE)

## Haftungsausschluss

Dies ist ein unabhängiges Community-Hilfsprogramm und keine offizielle Duino-Coin-Version.

Duino-Coin und zugehörige Komponenten gehören den jeweiligen Rechteinhabern. Das Repository verteilt ausschließlich die von der Community erstellten Automatisierungsskripte und die Dokumentation.

## Lizenz

Die Skripte in diesem Repository stehen unter der MIT-Lizenz. Siehe [LICENSE](LICENSE).

[⬆ Zurück zur Sprachauswahl](#top)

---

<a id="magyar"></a>

# 🇭🇺 Magyar

[⬆ Vissza a nyelvválasztóhoz](#top) · [🇬🇧 Ugrás az angol részhez](#english) · [🇩🇪 Ugrás a német részhez](#deutsch)

## Áttekintés

A Duino-Coin AVR AutoConfig egy hordozható Windows-segédprogram, amely egyszerűbbé teszi a kezdők első beállítását, és javíthatja a miner rendelkezésre állását.

A program:

1. felsorolja az aktív Windows soros portokat;
2. kizárja a Bluetooth soros kapcsolatokat;
3. COM-szám szerint rendezi a megmaradt portokat;
4. dinamikusan létrehozza a `Duino-Coin AVR Miner 4.3/Settings.cfg` fájlt;
5. `1` és `N` közötti folyamatos azonosítókat készít;
6. időbélyeges biztonsági másolatot készít a meglévő konfigurációról;
7. alapértelmezetten elindítja a `Duino_AVR_Miner_restarter_v1_1.exe` fájlt.

## Biztonsági és terjesztési tudnivalók

Ez a repository **nem tartalmazza** a Duino-Coin EXE- vagy DLL-fájljait. A hivatalos Duino-Coin Windows-csomagot külön kell letölteni.

Soha ne töltsd fel nyilvánosan:

- a személyes `Setup_Settings.txt` fájlt;
- a létrehozott `Settings.cfg` fájlt;
- a Duino-Coin felhasználónevedet;
- a mining key értékét;
- az EXE- vagy DLL-fájlokat;
- a konfiguráció biztonsági mentéseit.

## Követelmények

- Windows 10 vagy Windows 11
- Windows PowerShell 5.1 vagy újabb
- Telepített USB-soros illesztőprogram
- Hivatalos Duino-Coin AVR Miner 4.3 Windows-csomag
- `Duino_AVR_Miner_restarter_v1_1.exe` a root mappában az alapértelmezett indító használatához

## Telepítés

1. Töltsd le vagy klónozd ezt a repositoryt.
2. Hozz létre egy `V2` nevű mappát a hivatalos `Duino-Coin_4.3_windows` csomag gyökérmappájában, majd másold bele ennek a repository-mappának a tartalmát, a miner mappa és az indító EXE mellé.
3. Nyisd meg az előre kitöltött `V2\Setup_Settings.txt` fájlt. Csak a `username` és a `mining_key` sorokat módosítsd; a többi sort hagyd meg.
4. Csatlakoztasd az AVR paneleket, és zárd be az AVR Miner minden futó példányát.
5. Indítsd el a `V2\Start-AVR-Miner.bat` fájlt. Az első sikeres futás után létrehozza a `Start AVR Miner.lnk` parancsikont a csomag gyökérmappájában, amellyel később egy kattintással frissíthetsz és indíthatsz.

Ha a `Setup_Settings.txt` hiányzik, az indító létrehozza a `Setup_Settings.example.txt` fájlból, majd leáll. Add meg a felhasználónevet és a mining keyt, majd indítsd újra.

**Régebbi verziók (V2 előtti):** Nevezd át a `Setup_Settings.example.txt` fájlt `Setup_Settings.txt` névre. A régebbi verzióknál töröld azokat a sorokat, amelyeket nem szeretnél felülíratni. A V2 beállítási fájlból ne törölj sorokat.

## Elvárt mappaszerkezet

```text
Duino-Coin_4.3_windows\
├── V2\
│   ├── Start-AVR-Miner.bat
│   ├── Create-AVR-Miner-Shortcut.ps1
│   ├── Update-DuinoPorts.ps1
│   ├── Setup_Settings.example.txt
│   └── Setup_Settings.txt
├── Duino_AVR_Miner_restarter_v1_1.exe
├── Start AVR Miner.lnk (az indító hozza létre)
└── Duino-Coin AVR Miner 4.3\
    ├── Settings.cfg (a V2 hozza létre vagy frissíti)
    └── Translations.json
```

A `V2` mappa a csomaggal együtt áthelyezhető. A `Settings.cfg` szükség esetén automatikusan létrejön; a hivatalos miner mappának már léteznie kell. A parancsikon abszolút elérési utat tárol; ha később áthelyezed a csomagot, futtasd egyszer a `V2\Start-AVR-Miner.bat` fájlt a parancsikon frissítéséhez.

A parancsikon a Windows beépített Parancssor ikonját használja. Ez egy ismert Windows-ikon, de nem bizonyítja a fájl biztonságosságát vagy hivatalos eredetét.

## Konfigurációs példa

```ini
username=YOUR_DUINO_USERNAME
donate=1
language=english
debug=n
soc_timeout=10
avr_timeout=10
discord_presence=y
periodic_report=300
mining_key=None
miner_exe=Duino_AVR_Miner_restarter_v1_1.exe
```

### Konfigurációs értékek

- `username`: a Duino-Coin felhasználónév;
- `donate`: fejlesztői támogatási szint `0` és `5` között;
- `language`: az AVR Miner felületének nyelve;
- `debug`: hibakeresési mód, értéke `y` vagy `n`;
- `soc_timeout`: hálózati időtúllépés másodpercben;
- `avr_timeout`: soros kommunikációs időtúllépés másodpercben;
- `discord_presence`: Discord Rich Presence, értéke `y` vagy `n`;
- `periodic_report`: időszakos jelentés gyakorisága másodpercben;
- `mining_key`: ha nincs mining key, az értéke `None`;
- `miner_exe`: az elindítandó program pontos fájlneve.

Az eredeti mining keyt írd a `Setup_Settings.txt` fájlba, ne Base64-értéket. A frissítő Base64-kódolással írja a `Settings.cfg` fájlba, ahogyan azt az AVR Miner elvárja. A Base64 visszafordítható kódolás, nem titkosítás, ezért nem védi meg a kulcsot attól, aki el tudja olvasni a konfigurációs fájlt.

A létrehozott `Settings.cfg` BOM nélküli UTF-8, minden sora Windows CRLF (`\r\n`) lezárást kap, az utolsó sor is.

Ha a `mining_key` értéke üres, a program ezt írja a konfigurációba:

```ini
mining_key = None
```

## Dinamikusan létrehozott értékek

Az alábbi értékeket a program automatikusan állítja elő, ezért ezeket nem kell kézzel megadni:

```ini
avrport = COM7,COM8,COM9,COM10
identifier = 1,2,3,4
```

Az `identifier` elemeinek száma mindig megegyezik a felismert soros portok számával.

Ha például kilenc megfelelő soros portot talál:

```ini
identifier = 1,2,3,4,5,6,7,8,9
```

## Soros portok felismerése

A program az akt_Miner_restarter_v1_1.exe
```

A restarter javíthatja a rendelkezésre állást, ha a miner leáll, lefagy vagy elveszíti a kapcsolatot.

Ha a `miner_exe`:

- hiányzik;
- üres;
- vagy az értéke `ask`;

akkor a program automatikusan a restartert használja.

Más indító használatához add meg annak pontos fájlnevét:

```ini
miner_exe=AVR_Miner.exe
```

A kiválasztott EXE-fájlnak közvetlenül a `Duino-Coin_4.3_windows` root mappában kell lennie.

## Biztonsági mentés és visszaállítás

A meglévő `Settings.cfg` cseréje előtt a program időbélyeges biztonsági mentést készít:

```text
Settings.cfg.20261117_164743.bak
```

Ha az új konfiguráció írása sikertelen, a program megpróbálja visszaállítani a korábbi konfigurációt.

## Hibaelhárítás

### Nem található soros port

Ellenőrizd:

- a Windows Eszközkezelőt;
- az USB-kábelt;
- az USB-hubot;
- az USB-soros illesztőprogramot;
- hogy a panel megjelenik-e a **Portok (COM és LPT)** részben.

### Nem megfelelő portok kerültek a listába

A BAT futtatása előtt válaszd le azokat az USB-soros eszközöket, amelyek nem tartoznak a minerhez.

A Bluetooth soros portokat a program automatikusan kizárja.

### Nem található az indító

Ellenőrizd a `miner_exe` pontos értékét:

```ini
miner_exe=Duino_AVR_Miner_restarter_v1_1.exe
```

Az EXE-fájlnak a root mappában kell lennie.

### PowerShell-házirend hiba

A BAT ezt a paramétert használja:

```powershell
-ExecutionPolicy Bypass
```

Ez csak az elindított PowerShell-folyamatra vonatkozik, és nem módosítja tartósan a Windows végrehajtási házirendjét.

### Nem található a Settings.cfg

A V2 frissítő automatikusan létrehozza a `Settings.cfg` fájlt. Ellenőrizd, hogy a hivatalos miner mappa a `V2` mellett található-e:

```text
Duino-Coin AVR Miner 4.3\
```

Nem kell először elindítanod a hivatalos AVR Minert a `Settings.cfg` létrehozásához.

## Projektfájlok

- Setup_Settings.example.txt
- Update-DuinoPorts.ps1
- Start-AVR-Miner.bat
- Create-AVR-Miner-Shortcut.ps1
- SECURITY.md
- CONTRIBUTING.md
- [Változásnapló](CHANGELOG.md)
- LICENSE

## Jogi nyilatkozat

Ez egy független közösségi segédprogram, nem a Duino-Coin hivatalos kiadása.

A Duino-Coin név és a kapcsolódó összetevők a saját jogosultjaikhoz tartoznak. A repository kizárólag a közösségi automatizáló szkripteket és dokumentációt terjeszti.

## Licenc

A repository saját szkriptjei MIT licenc alatt használhatók. Lásd: LICENSE.

#top
