# Eggcellent

A full-featured system cleaner and utility toolkit for Windows — built with C# / WPF and styled with **MahApps.Metro**.

![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform: Windows](https://img.shields.io/badge/platform-Windows%2010%2F11-0078D6.svg)
![.NET 10](https://img.shields.io/badge/.NET-10.0-512BD4.svg)
![WPF](https://img.shields.io/badge/UI-WPF%20%2F%20MahApps.Metro-2F6FED.svg)

## Features

- **Dashboard** — disk usage per drive, plus a one-click quick scan for junk.
- **Smart Clean** — scans and cleans temp files, Windows Error Reports, thumbnail cache, Recent Items, Chrome/Edge/Firefox cache, Delivery Optimization cache, Windows Update cache, Prefetch, a previous Windows install (`Windows.old`), and the Recycle Bin. Riskier/system-owned categories (Windows Update cache, Prefetch, `Windows.old`) are unchecked by default — you opt in.
- **Disk Analyzer** — pick any folder and see which subfolders are eating your space, with a drill-down breadcrumb so you can dig deeper.
- **Large Files** — find the biggest files under a folder (adjustable size threshold), with one-click delete.
- **Duplicate Finder** — hashes files in a folder to find true duplicates and lets you clear out the extras, keeping the oldest copy by default.
- **Uninstaller** — lists installed programs (from the Windows Uninstall registry keys, searchable and showing size), and launches each app's own uninstaller.
- **File Shredder** — securely deletes chosen files with 1–7 configurable overwrite passes before removal, for files you don't want recoverable by normal means.
- **Startup Manager** — view, enable/disable, or remove apps that launch with Windows (current-user entries; machine-wide entries are shown but need admin rights to change, and the app tells you so instead of failing silently).
- **Memory Map** — a live look at physical memory: a live breakdown (physical memory in use, system cache/standby, committed memory, kernel pool, process/thread/handle counts), a sortable per-process working-set list, and "purge" actions — Empty Standby List, Empty Priority 0 Standby List, Flush Modified Page List, and Empty All Working Sets. These need Eggcellent running as administrator; if it isn't, the app tells you up front rather than letting the action silently fail. This is a simplified summary view, not a full color-coded PFN-level map — that needs querying the undocumented PFN database directly, which is far more invasive than a general cleaner needs.
- **Toolbox** — one-click safe utilities: flush DNS cache, free up idle memory, empty the Recycle Bin, and quick links to Windows' own System Protection, Disk Cleanup, and Task Manager.
- **Registry** — deliberately does **not** scan or auto-clean the registry. Instead it explains why (see below) and gives you a button to open the real Registry Editor for manual review, with a reminder to back up first.

## License

MIT — see [LICENSE](LICENSE). Both dependencies (`MahApps.Metro` and
`MahApps.Metro.IconPacks`) are also MIT-licensed, so there's nothing else to reconcile.

## Contact & contributing

Please use GitHub Issues for bug reports, feature requests, and questions — it's the primary way to reach the maintainer(s) and keeps a public record other users can search before filing a duplicate: `https://github.com/frankwwu/Eggcellent/issues`.

For anything that shouldn't be public (e.g. a security issue), reach out at `frankwwu@gmail.com`.
