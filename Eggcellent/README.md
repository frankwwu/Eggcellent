<div align="center">

# Eggcellent

**A full-featured system cleaner and utility toolkit for Windows.**

![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform: Windows](https://img.shields.io/badge/platform-Windows%2010%2F11-0078D6.svg)
![.NET 10](https://img.shields.io/badge/.NET-10.0-512BD4.svg)
![WPF](https://img.shields.io/badge/UI-WPF%20%2F%20MahApps.Metro-2F6FED.svg)

[Download](#download) · [Features](#features) · [Building from source](#building-from-source) · [Contributing](#contact--contributing)

</div>

---

Eggcellent cleans up junk files, finds what's eating your disk space, manages startup programs and installed apps, and gives you a live look at physical memory — all from one lightweight, native Windows app. Built with C# and WPF, styled with [MahApps.Metro](https://mahapps.com/).

<!-- Add a screenshot or two here once you have them, e.g.:
![Dashboard](docs/screenshots/dashboard.png)
-->

## Table of contents

- [Features](#features)
- [Appearance & window state](#appearance--window-state)
- [Download](#download)
- [Building from source](#building-from-source)
- [Building a distributable](#building-a-distributable)
- [Releasing](#releasing)
- [Why no registry cleaner](#why-no-registry-cleaner)
- [Project structure](#project-structure)
- [Safety notes](#safety-notes)
- [License](#license)
- [Contact & contributing](#contact--contributing)

## Features

| Tab                  | What it does                                                                                                                                                                                                                                                                                                                                                                                            |
| -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Dashboard**        | Disk usage per drive, plus a one-click quick scan for junk.                                                                                                                                                                                                                                                                                                                                             |
| **Smart Clean**      | Scans and cleans temp files, Windows Error Reports, thumbnail cache, Recent Items, Chrome/Edge/Firefox cache, Delivery Optimization cache, Windows Update cache, Prefetch, a previous Windows install (`Windows.old`), and the Recycle Bin. Riskier/system-owned categories are unchecked by default — you opt in.                                                                                      |
| **Disk Analyzer**    | Pick any folder and see which subfolders are eating your space, with a drill-down breadcrumb so you can dig deeper.                                                                                                                                                                                                                                                                                     |
| **Large Files**      | Find the biggest files under a folder (adjustable size threshold), with one-click delete.                                                                                                                                                                                                                                                                                                               |
| **Duplicate Finder** | Hashes files in a folder to find true duplicates and lets you clear out the extras, keeping the oldest copy by default.                                                                                                                                                                                                                                                                                 |
| **Uninstaller**      | Lists installed programs (from the Windows Uninstall registry keys, searchable and showing size), and launches each app's own uninstaller.                                                                                                                                                                                                                                                              |
| **File Shredder**    | Securely deletes chosen files with 1–7 configurable overwrite passes before removal, for files you don't want recoverable by normal means.                                                                                                                                                                                                                                                              |
| **Startup Manager**  | View, enable/disable, or remove apps that launch with Windows. Current-user entries only by default; machine-wide entries need admin rights, and the app tells you so instead of failing silently.                                                                                                                                                                                                      |
| **Memory Map**       | A live breakdown of physical memory in use, system cache/standby, committed memory, kernel pool, and process/thread/handle counts, plus a sortable per-process working-set list and "purge" actions (Empty Standby List, Empty Priority 0 Standby List, Flush Modified Page List, Empty All Working Sets). Needs admin rights — the app tells you up front rather than letting an action silently fail. |
| **Toolbox**          | One-click safe utilities: flush DNS cache, free up idle memory, empty the Recycle Bin, and quick links to Windows' own System Protection, Disk Cleanup, and Task Manager.                                                                                                                                                                                                                               |
| **Registry**         | Deliberately does **not** scan or auto-clean the registry — see [why](#why-no-registry-cleaner) — and instead gives you a button to open the real Registry Editor for manual review.                                                                                                                                                                                                                    |

## Appearance & window state

- A **Color** menu in the top-right lets you switch the accent color to any MahApps accent; your choice is saved and restored on next launch.
- Window position, size, and maximized state are remembered between launches, with a couple of guardrails: if the saved position would put the window off-screen (e.g. it was last closed on a second monitor that's no longer connected), it recenters instead; and if the window was maximized, the *restored* size is what's remembered for next time, not the full-screen dimensions.

## Download

Grab the latest release from the **[Releases page](../../releases)** — two options are usually offered:

- **`Eggcellent-portable-win-x64.zip`** — unzip anywhere and run `Eggcellent.exe`. No install step, no admin rights needed to run it, no Start Menu entry.
- **`EggcellentSetup.exe`** — a normal installer: Start Menu shortcut, optional desktop shortcut, and a proper uninstaller entry in "Apps & features."

Neither is code-signed, so first run will show a Windows SmartScreen "Unknown Publisher" warning — that's expected for an indie, unsigned build.

## Building from source

Requirements:

- Windows 10/11
- [.NET 10 SDK](https://dotnet.microsoft.com/download)
- Internet access on first build, to restore the `MahApps.Metro` and `MahApps.Metro.IconPacks` NuGet packages

```
cd Eggcellent
dotnet restore
dotnet run
```

Or open the folder in Visual Studio and press F5.

## Building a distributable

Two options, depending on how much polish you want vs. how little extra tooling you want to install:

### Option A: Portable ZIP (simplest — no extra tools)

`installer/build-portable.ps1` publishes a self-contained build and zips it up. No third-party tools — just the .NET SDK you already need to build the app at all (`Compress-Archive` is built into PowerShell).

```
cd Eggcellent\installer
.\build-portable.ps1
```

Output: `installer\Output\Eggcellent-portable-win-x64.zip`

### Option B: Installer wizard (Inno Setup)

`installer/Eggcellent.iss` + `build-installer.ps1` produce `EggcellentSetup.exe` — a normal installation wizard with a Start Menu entry, an optional desktop shortcut, and a proper entry in "Apps & features" for uninstalling. This needs [Inno Setup 6](https://jrsoftware.org/isdl.php) installed, since nothing in the .NET SDK builds this kind of installer on its own.

```
cd Eggcellent\installer
.\build-installer.ps1
```

Output: `installer\Output\EggcellentSetup.exe`

If you'd rather run the two steps yourself, or use the Inno Setup Compiler's own IDE:

```
dotnet publish Eggcellent.csproj -c Release -r win-x64 --self-contained true -p:PublishReadyToRun=false
```

then open or compile `installer\Eggcellent.iss` with `ISCC.exe`.

The installer requests administrator rights (it installs to Program Files); this is separate from the in-app elevation Memory Map and Startup Manager ask for when you use their admin-only actions. The portable build needs no elevation to run.

## Releasing

Eggcellent is distributed via [GitHub Releases](https://docs.github.com/en/repositories/releasing-projects-on-github) — there's no Microsoft Store listing or package manager entry (yet). To cut a release:

1. Update `<Version>` in `Eggcellent.csproj`.
2. Build whichever distributable(s) you want to ship (see [Building a distributable](#building-a-distributable)) and smoke-test on a clean machine or VM.
3. On GitHub: **Releases → Draft a new release**, tag it `vX.Y.Z`, write release notes, and attach `Eggcellent-portable-win-x64.zip` and/or `EggcellentSetup.exe` as binary assets — both can be offered side by side, letting people choose.
4. Publish the release.

## Why no registry cleaner

Automated registry cleaning is a classic "cleaner app" feature that Eggcellent skips on purpose. There's no reliable way for software to tell an unused registry entry from one an app still depends on, so these tools routinely delete things that turn out to matter — for a space/performance gain that's negligible on modern Windows anyway. The Registry tab explains this in the app itself and just opens Registry Editor for you to review and edit by hand, rather than automating changes it can't fully verify are safe.

## Project structure

```
Eggcellent/
├── Models/        Plain data models (CleanCategory, FileItem, DuplicateGroup, StartupItem,
│                   DriveUsage, InstalledAppItem, FolderSizeItem)
├── Services/       All the scanning/cleaning/registry/process logic, no UI code
├── ViewModels/     One view model per feature tab, plus MainViewModel for navigation
├── Views/          One UserControl per tab, MahApps-styled
├── Common/         RelayCommand, ViewModelBase, ByteFormatter
├── installer/      Installer + portable-build scripts — see "Building a distributable"
├── Eggcellent.ico     App/window icon, also used by the installer and shortcuts
├── MainWindow.xaml MetroWindow shell: nav rail + content area
└── App.xaml        MahApps theme resources + Eggcellent's own colors/styles
```

Standard MVVM: `MainWindow` hosts a `ContentControl` bound to
`MainViewModel.CurrentViewModel`, and `DataTemplate`s in `MainWindow.xaml` map each view model type to its matching view.

## Safety notes

- This must be built and run on Windows — WPF, the Recycle Bin API, registry access, and process APIs are all Windows-only.
- Deletion is real and permanent everywhere except the Recycle Bin (emptied via the standard Shell API) and Shredder (which is *designed* to be permanent). Smart Clean, Large Files, Duplicate Finder, Uninstaller, and Shredder all confirm before acting.
- Startup Manager only modifies `HKEY_CURRENT_USER` by default; `HKEY_LOCAL_MACHINE` entries need Eggcellent run as administrator, and the app says so rather than failing silently.
- Windows Update cache and Prefetch cleanup are best-effort — some files may be locked by a running service and are skipped safely rather than causing an error.
- Memory Map's four action buttons call the same undocumented-but-widely-used `NtSetSystemInformation` technique the well-known `EmptyStandbyList` tool uses. They require the process to hold `SeProfileSingleProcessPrivilege`, which in practice means running Eggcellent elevated ("Run as administrator") — the app detects elevation up front and asks for confirmation before trying if it isn't elevated, rather than pretending the action succeeded.
- To add more Smart Clean categories, add another entry to `CleanerService.CreateDefaultCategories()`.

## License

MIT — see [LICENSE](LICENSE). Both dependencies (`MahApps.Metro` and `MahApps.Metro.IconPacks`) are also MIT-licensed, so there's nothing else to reconcile.

(If you'd rather use Apache 2.0 — e.g. for its explicit patent grant — swapping the `LICENSE` file is the only change needed; nothing in the code depends on which one you pick.)

## Contact & contributing

Please use `https://github.com/frankwwu/Eggcellent/issues` for bug reports, feature requests, and questions — it's the primary way to reach the maintainer(s) and keeps a public record other users can search before filing a duplicate.

For anything that shouldn't be public (e.g. a security issue), reach out at frankwwu@gmail.com` — replace this with a real address or alias before publishing; it's left as a placeholder rather than a personal email on purpose.
