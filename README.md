# BackupSettings

## Original project

- Original repository: https://github.com/huha001/BackupSettings
- Original author(s): huha (huha001)
- Licence: GNU General Public License v3.0 (see LICENSE).
- This repository is an unofficial MediaPortal 1.39 port maintained by the
  Mediaportal-Plugin-Team. All credit for the original work remains with its authors.

BackupSettings backup and restore plugin for MediaPortal 1.39 and TV Server (x64).

Ported to **MediaPortal 1.39** and built for **x86 and x64**. The plugin assembly is
AnyCPU, so the same DLL runs in both clients.

## Installation

Ready-made package: `dist/BackupSettings.mpe1` - install it from MediaPortal Configuration via
*Extensions -> File -> Install package*.

## Building

Requirements: Visual Studio Build Tools (MSBuild) and a MediaPortal 1.39
installation (`C:\Program Files\Team MediaPortal\MediaPortal` for the 64-bit
client, the x86 installation path for the 32-bit client).

```
msbuild BackupSettings/BackupSettingsMP/BackupSettingsMP/BackupSettingsMP.csproj /t:Rebuild /p:Configuration=Release /p:Platform=AnyCPU ^
  /p:MediaPortalInstallPath="C:\Program Files\Team MediaPortal\MediaPortal\"
```

## Status

* builds against MediaPortal 1.39 (Release) with 0 errors
* TV Server plugin loads in the x64 load probe (BackupSettingsTV.dll 1.3.0.999, 13 types)
* MediaPortal process plugin starts in the x64 test client
* package passes release preflight and portable client smoke test

Origin and licence: see `NOTICE.md`.
