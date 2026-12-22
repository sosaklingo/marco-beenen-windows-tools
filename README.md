# Marco Beenen - Windows Tools v5.0

Een pakket voor Windows-diagnose, onderhoud en ingebouwde hulpmiddelen.  
A package for Windows diagnostics, maintenance and built-in tools.

[Nederlands](#nederlands) · [English](#english)

**[Download Windows Tools v5.0 (ZIP)](https://raw.githubusercontent.com/sosaklingo/marco-beenen-windows-tools/main/Marco%20Beenen%20-%20Windows%20Tools%20v5.0.zip)**

## Nederlands

### Snel beginnen

1. Download en pak de volledige ZIP uit in één map.
2. Open `START - Windows Tools.bat`.
3. Kies **1 Nederlands** of **2 English**. Met **L** wijzigt u de taal vanuit het hoofdmenu.
4. Met **4 > 2** opent u de PDF-handleiding in de gekozen taal.

Het hoofdmenu, de submenu's en Fan Control zijn tweetalig. Losse hulpmiddelen kunnen Nederlandse meldingen, invoervragen en rapporten tonen. Windows-vensters volgen de taal van Windows.

| Keuze | Functies |
|---|---|
| 1 Diagnose en tests | Computerdiagnose, hardware, opslag, geheugen, netwerk, accu, RDP Wrapper en Fan Control |
| 2 Onderhoud en beveiliging | App-updates, DISM/SFC, Defender, herstelpunten, tijdelijke bestanden, Windows Update en driverback-up |
| 3 Windows-hulpmiddelen en apparaten | Apparaatbeheer, Logboeken, Taakbeheer, Broncontrole, Geluid en Windows-instellingen |
| 4 Rapporten en informatie | Rapportenmap, PDF-handleiding, systeeminformatie, crashrapport en pakket-zelftest |
| 5 Overig en energie | Uitschakeltimer instellen of annuleren |
| 6 Geavanceerd | Formatteren van fysieke schijf 2. Lees eerst de DiskPart-waarschuwing. |

### Fan Control

Ga naar **1 > E**. Het Fan Control-menu neemt de gekozen taal over. Optie 1 opent de Nederlandse handleiding en optie 2 de Engelse. Beide originele PDF's bevatten de foto's en het screenshot van de Fan Control V289-praktijktest. Optie 3 start een bestaande standaardinstallatie. Met optie 4 opent u de officiële downloadpagina en met optie 5 wijzigt u de taal van dit submenu. De ventilatortest blijft handmatig.

### Veilig gebruik

- **Gebruik `format-disk-2.bat` niet zomaar.** Gebruik het alleen als u DiskPart en de risico's begrijpt. Controleer het model, de capaciteit en de volumes van fysieke schijf 2. Alle gegevens op die schijf worden gewist. Fysieke schijf 2 is iets anders dan station D:.
- Sla uw werk op vóór een uitschakeling, herstart of herstelactie. Bij een fout tijdens het annuleren kan een geplande uitschakeling nog doorgaan.
- Windows Update uitschakelen kan beveiligingsupdates tegenhouden. Gebruik die functie alleen op een eigen, onbeheerde computer. Voor een tijdelijke pauze opent u Windows Update-instellingen via **3 > B**.
- Rapporten staan meestal in **Bureaublad\Computerdiagnose rapporten**. Bekijk of ze persoonsgegevens bevatten voordat u ze deelt.

### Handleidingen

- [Windows Tools in het Nederlands (PDF)](./Marco%20Beenen%20-%20Windows%20Tools%20v5.0/Handleiding%20computer%20testen%20-%20Marco%20Beenen.pdf)
- [Windows Tools in het Nederlands (TXT)](./Marco%20Beenen%20-%20Windows%20Tools%20v5.0/LEES%20MIJ%20-%20Handleiding%20computer%20testen.txt)
- [Originele Fan Control-handleiding in het Nederlands (PDF)](./Marco%20Beenen%20-%20Windows%20Tools%20v5.0/Fan_Control_Handleiding_NL.pdf)
- [RDP Wrapper-diagnose in Nederlands en Engels (TXT)](./Marco%20Beenen%20-%20Windows%20Tools%20v5.0/LEESMIJ_RDP.txt)

## English

### Quick start

1. Download and extract the entire ZIP into one folder.
2. Open `START - Windows Tools.bat`.
3. Choose **1 Nederlands** or **2 English**. Press **L** in the main menu to switch languages.
4. Choose **4 > 2** to open the PDF guide in the selected language.

The launcher, its submenus and Fan Control support both languages. Individual tools can display Dutch messages, input prompts and reports. Windows dialogs use your Windows language.

| Option | Tools |
|---|---|
| 1 Diagnosis and tests | Computer diagnostics, hardware, storage, memory, networking, battery, RDP Wrapper and Fan Control |
| 2 Maintenance and security | App updates, DISM/SFC, Defender, restore points, temporary files, Windows Update and driver backup |
| 3 Windows tools and devices | Device Manager, Event Viewer, Task Manager, Resource Monitor, Sound and Windows settings |
| 4 Reports and information | Reports folder, PDF guide, system information, crash report and package self-test |
| 5 Other tools and power | Schedule or cancel a shutdown |
| 6 Advanced | Format physical Disk 2. Read the DiskPart warning first. |

### Fan Control

Go to **1 > E**. The Fan Control menu follows the selected language. Option 1 opens the original Dutch guide and option 2 opens the original English guide. Both include the case photographs and the Fan Control V289 screenshot. Option 3 opens a standard installation, option 4 opens the official download page, and option 5 switches this submenu's language. Fan testing is manual.

### Safety

- **Use `format-disk-2.bat` only if you understand DiskPart and its risks.** Verify the model, capacity and volumes of physical Disk 2. All data on that disk will be erased. Physical Disk 2 is different from the D: drive letter.
- Save your work before shutting down, restarting or running recovery. If Windows reports an error while cancelling a shutdown, it may still occur.
- Turning off Windows Update can delay security fixes. Make changes only on a PC you manage. For a temporary pause, open Windows Update settings via **3 > B**.
- Most reports are in the desktop folder **Computerdiagnose rapporten**. Review them for private information before sharing.

### Guides

- [Windows Tools User Guide in English (PDF)](./Marco%20Beenen%20-%20Windows%20Tools%20v5.0/Windows%20Tools%20User%20Guide%20-%20Marco%20Beenen.pdf)
- [Windows Tools User Guide in English (TXT)](./Marco%20Beenen%20-%20Windows%20Tools%20v5.0/READ%20ME%20-%20Windows%20Tools%20User%20Guide.txt)
- [Original English Fan Control guide (PDF)](./Marco%20Beenen%20-%20Windows%20Tools%20v5.0/Fan_Control_Troubleshooting_EN.pdf)
- [RDP Wrapper diagnostic in Dutch and English (TXT)](./Marco%20Beenen%20-%20Windows%20Tools%20v5.0/LEESMIJ_RDP.txt)

## Pakketcontrole / Package check

**v5.0 · 59 bestanden / files**  
50 BAT, 1 CMD, 1 PS1, 3 TXT and 4 PDF.

Kies **4 > 5** na het uitpakken om te controleren of de bestanden en menuverwijzingen compleet zijn.  
Choose **4 > 5** after extracting the archive to check the package files and menu links.

[Versie 4.5 / Version 4.5](./Marco%20Beenen%20-%20Windows%20Tools%20v4.5.zip) · [Versie 4.3 / Version 4.3](./Marco%20Beenen%20-%20Windows%20Tools%20v4.3.zip)

**Marco Beenen · 22 December 2026**
