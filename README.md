# Windows-RDX-Collector
**Developed by [notbot06](https://github.com/notbot06)**

A lightweight, non-admin utility for Windows 11 designed to harvest Retail Demo (RDX) assets and OEM-branded wallpapers.

## UPDATE
Upon testing on a production RDX device, RDX machines block the execution of .bat, .ps1, and even opening command prompt. :(
The wallpaper collector will still work on non-RDX machines, and will eventually become its own independant script...
The current scripts will become archived and the next release will just be shortcuts to the folders. Some manual copy-and-pasting is required...

## --How to still collect RDX and wallpaper files
Below are the manual steps to grab the content off of an RDX machine:

1. There should be 2 shortcut files in the [Releases](https://github.com/notbot06/Windows-RDX-Collector/releases) page, one for the OEM wallpapers folder, and one for the RetailDemo folder. Open one of your choosing.
2. Once you're in that folder, press ctrl+A to select all, and copy them to your clipboard.
3. Open your USB, and create a folder with the device name or something rememberable, and create a folder inside that to keep your RetailDemo folder and Wallpapers seperate...
4. Paste the contents of your clipboard into that folder...
5. You're done! Don't forget to eject your USB using the "Safely remove hardware" icon on your taskbar. 

---
## Old Instructions (For V1-4/7/26 or Non-RDX machines)
## 📖 How to Use (Quick Start)

1. **Download:** Visit the releases page and download the Zip file in the latest release (ex. Windows-RDX-Collector.V1.4-7-26.zip,) then extract it to your USB drive (e.g., `D:\your_folder`).
2. **Plug In:** Insert the USB drive into the target Windows 11 machine.
3. **Run:** Double-click `Run-Collector.bat` inside your chosen folder.
4. **Select:** Choose an option from the menu:
   - `1` for Everything
   - `2` for RDX Assets (Videos/Files)
   - `3` for Wallpapers Only
5. **Done:** The files will be saved automatically into timestamped folders on your USB!

---

## 🛠️ Features
- **No Admin Required:** Safely copies files without needing to "Run as Administrator."
- **Fully Portable:** No installation needed; runs entirely from the USB drive.
- **Smart Organization:** Files are sorted by: `Category > Date > Manufacturer_Model`.

## 📂 Folder Structure
Once run, your folder will look like this:
```text
\your_folder\
├── RDX-Assets\
│   └── 2026-04-07\
│       └── LENOVO_21QTCTO1WW\
└── Wallpapers\
    └── 2026-04-07\
        └── LENOVO_21QTCTO1WW\
```
## ⚖️ License
This project is licensed under the MIT License. Attribution to notbot06 is required.
