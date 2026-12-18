# Ferrematica — Releases

Download page for the Ferrematica installers. The source code lives in separate private repositories; this repository only publishes builds.

All downloads are in **[Releases](../../releases)**. Each product has its own tag prefix:

| Product | Tag | File |
|---|---|---|
| Ferrematica Express (Android app for the owner and delivery staff) | `app-vX.Y.Z` | `ferrematica-express-X.Y.Z.apk` |
| Sistema de Gestión Pyme (Windows point of sale and billing) | `pos-vX.Y.Z` | `SistemaGestionPyme-X.Y.Z.zip` |

## Install the Android app

1. Open the latest `app-v…` release on the phone and download the `.apk`.
2. Open the downloaded file. If Android asks, allow installing apps from this source.
3. Installing over a previous version keeps the data and the session.

An account created by the owner is required to sign in.

## Install the point of sale (Windows)

1. Download the `.zip` of the latest `pos-v…` release.
2. Extract the **whole** folder (for example to `C:\SistemaGestionPyme`). The `.exe` does not run on its own: it needs the `app` and `runtime` folders next to it (Java is bundled, nothing else to install).
3. Run `SistemaGestionPyme.exe`.

**Updating — do not delete the database.** All sales, products and settings live in `gestion_pyme.db`, inside the program folder, and the download does not include it. To update:

1. Close the program and make a backup from *Configuración* (or copy `gestion_pyme.db` somewhere safe).
2. Extract the new `.zip` and copy `SistemaGestionPyme.exe`, `app` and `runtime` over the old ones.
3. Never delete the program folder or `gestion_pyme.db`.

## Publishing a release

Use `release.sh` from Git Bash (requires the GitHub CLI logged in):

```bash
./release.sh app 1.0.1   # builds nothing: uploads App/build/app/outputs/flutter-apk/app-release.apk
./release.sh pos 1.4.0   # zips SistemaGestionFerreteria/dist/SistemaGestionPyme and uploads it
```

Build first:

- App: `flutter build apk --release --dart-define-from-file=dart_define.json` (inside `App/`).
- POS: `dist\build-installer.bat` (inside `SistemaGestionFerreteria/`).
