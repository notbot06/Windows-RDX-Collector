# Windows-RDX-Collector
**Developed by [notbot06](https://github.com/notbot06)**

A lightweight, non-admin utility for Windows 11 designed to harvest Retail Demo (RDX) assets and OEM-branded wallpapers.

---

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
