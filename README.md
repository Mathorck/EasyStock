<p align="center">
  <img src="docs/images/icon.png" alt="EasyStock icon" width="96">
</p>

# 📦 EasyStock: Your Offline NFC Stock Manager

<p align="center">
  <a href="https://github.com/Mathorck/EasyStock/releases/latest"><img src="https://raw.githubusercontent.com/Kunzisoft/Github-badge/main/get-it-on-github.png" alt="Get it on GitHub" height="60"></a>
</p>

<p align="center">
  <a href="https://github.com/Mathorck/EasyStock/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Mathorck/EasyStock"></a>
  <a href="https://github.com/Mathorck/EasyStock/actions/workflows/release.yml"><img alt="Release workflow" src="https://img.shields.io/github/actions/workflow/status/Mathorck/EasyStock/release.yml?label=release"></a>
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-blue"></a>
  <img alt="Platform: Android" src="https://img.shields.io/badge/platform-Android-3DDC84?logo=android&logoColor=white">
  <img alt="Min API 26" src="https://img.shields.io/badge/min%20API-26-brightgreen">
  <img alt="Kotlin 2.4.21" src="https://img.shields.io/badge/Kotlin-2.4.21-7F52FF?logo=kotlin&logoColor=white">
  <img alt="Compose Multiplatform 1.12.2" src="https://img.shields.io/badge/Compose%20Multiplatform-1.12.2-4285F4?logo=jetpackcompose&logoColor=white">
</p>

---

## Screenshots

<table align="center">
  <tr>
    <td align="center" valign="top"><img src="docs/images/screenshots/stock-list.png" width="250" alt="Stock list with low-stock flags and attribute summaries"><br><sub><i>Stock list with low-stock flags and attribute summaries</i></sub></td>
    <td align="center" valign="top"><img src="docs/images/screenshots/article-detail.png" width="250" alt="Article detail: photo, properties, stock and NFC tag"><br><sub><i>Article detail: photo, properties, stock and NFC tag</i></sub></td>
    <td align="center" valign="top"><img src="docs/images/screenshots/scan-unknown-tag.png" width="250" alt="Scanning an unknown tag: link or create an article or a location"><br><sub><i>Scanning an unknown tag: link or create an article or a location</i></sub></td>
  </tr>
  <tr>
    <td align="center" valign="top"><img src="docs/images/screenshots/location-contents.png" width="250" alt="Scanning a location tag: its contents, sub-locations included"><br><sub><i>Scanning a location tag: its contents, sub-locations included</i></sub></td>
    <td align="center" valign="top"><img src="docs/images/screenshots/locations.png" width="250" alt="Locations with hierarchy, icons and colors"><br><sub><i>Locations with hierarchy, icons and colors</i></sub></td>
    <td align="center" valign="top"><img src="docs/images/screenshots/attribute-editor.png" width="250" alt="Measurement attribute with a unit per value"><br><sub><i>Measurement attribute with a unit per value</i></sub></td>
  </tr>
  <tr>
    <td align="center" valign="top"><img src="docs/images/screenshots/review-checklist.png" width="250" alt="Stock review: check each article or unit of a location"><br><sub><i>Stock review: check each article or unit of a location</i></sub></td>
    <td align="center" valign="top"><img src="docs/images/screenshots/review-summary.png" width="250" alt="Review summary before applying the changes"><br><sub><i>Review summary before applying the changes</i></sub></td>
    <td align="center" valign="top"><img src="docs/images/screenshots/backup.png" width="250" alt="Backup and transfer: file, QR code or Wi-Fi"><br><sub><i>Backup and transfer: file, QR code or Wi-Fi</i></sub></td>
  </tr>
</table>

---

## About EasyStock

EasyStock is a free, open-source Android app to manage a physical stock with NFC tags. Scan the tag on a shelf or bin to see the article, update the quantity on the spot, and see at a glance when stock drops below a threshold.

It is built for small businesses (1-5 people), associations and hobbyists who can't justify paid tools. Everything works offline on the phone: no server, no account, no tracking. Data stays on the device, which keeps personal data minimal and local, in line with the Swiss nFADP and the GDPR.

Standalone first, server optional: a team can connect its phones to an EasyStock server (a separate, self-hosted project) to share one stock. Until you connect, the app makes no network call and nothing changes.

Target hardware budget: 100 CHF. 3D-printable NFC tag holders will be published separately.

---

## 🎓 School project

<p align="center">
  <a href="https://www.cpne.ch"><img src="docs/images/cpne-logo.png" alt="CPNE logo" height="60"></a>
</p>

EasyStock is my TIP (2026-2027) at the [CPNE](https://www.cpne.ch), Centre de formation professionnelle neuchâtelois, Technologies et Industrie pole (CPNE-TI).

---

## ⚠️ Disclaimer

- **EARLY VERSION**: EasyStock is at 0.x. The data format may change between minor versions.
- **BACK UP BEFORE UPDATING**: export a backup file first (Settings > backup).
- **USE PERMANENT-UID NFC TAGS**: NTAG213, NTAG215 or NTAG216. Not bank cards or phone-emulated cards, whose ID changes on every read.
- **iOS IS NOT SUPPORTED**: the iOS target compiles from the same code but is not tested.
- **SERVER MODE IS NEW**: it needs an EasyStock server, and joining a server needs an empty phone (export a backup first).

---

## 🏷️ Supported NFC tags

- The app reads the tag UID in reader mode (NFC-A/B/F/V). It does not read or write NDEF data, so tags stay untouched.
- One tag belongs to one article OR one location, never both. A scan looks it up by its tag ID. Deleting an article frees its tag for reuse.
- A location can optionally have its own tag: scanning it shows the location contents, sub-locations included.
- NFC needs a real device, the emulator can't scan.

---

## Features

### NFC scan
- Scan an article tag to open the article and its stock.
- Scan a location tag to see what is stored there, sub-locations included.
- An unknown tag can be linked to an existing article or location, or used to create one.

### Stock and search
- Quantities per article. Add, remove or move stock in one tap. Tools move unit by unit.
- Filters: location, category, type (consumables or tools), low or out of stock, with or without NFC tag, attribute.
- Search across names and attributes.
- History of every movement on the article page.

### Articles and photos
- Take a picture or pick one from the gallery, then crop it.

### Attributes and measurements
- Custom attributes per category: text, number, or measurement with a unit chosen per value.

### Name templates
- Build the article name from its attributes and its category (`{category}`).

### Tools and consumables
- Track tools one by one (serial units with their own properties and location), or count consumables as a quantity.

### Locations
- Hierarchy (room > shelf > bin), with an icon and a color per location.

### NFC tags
- List every linked tag (articles and locations), search by name or tag ID, scan a tag to find it, move it to another article or location, or unlink it.

### Low stock
- Threshold per article: a badge on the article and a "low stock" filter. Not applied to serial-tracked articles.

### Stock review
- Go through a location, tick off what is there, and see the gaps in a summary.
- Flag wrong info during a review: it shows on the article page until marked fixed.

### Backup and transfer
- Export to a file, a QR code, or over the local Wi-Fi.
- Optional password. Merge into or replace the existing data.
- Google cloud backup and phone-to-phone transfer never copy the app data (stock, photos, automatic backups, settings): it stays on the phone until you send a backup yourself.

### Settings and app info
- Language: English, French, German.
- Phone colors (Android 12+): use the wallpaper colors, or turn them off.
- App info: version, data counts, device details to copy into a bug report (no stock contents).
- Reset all data, with a typed confirmation and an offer to make a backup first.

### Server mode (optional)
- Connect from Settings > Server: scan the QR code from an administrator, or type the server address. Plain HTTP shows a warning, a self-signed HTTPS certificate is accepted only when it matches the fingerprint in the QR code.
- Roles: Admin, Editor, Viewer, Guest. The app hides what a role can't do. Guests only see the stock.
- Account: display name, password change, log out (this erases the server data from the phone). A Guest can be promoted by an Admin.
- Your personal data (nFADP, GDPR): "Download my data" saves or shares a JSON file with everything the server holds about you (account, devices, sessions, your movements), never other users' data. "Delete my account" erases your account and personal data from the server (your movements stay, shown as "Deleted user"), then disconnects the phone and erases its server data. Changes not sent yet are offered in an automatic backup first. The last Admin can't delete their account.
- Administration (Admin only): users and roles, devices, invites, a printed QR code for Guests (PDF), server backup, server settings.
- Sync with the server: when the app opens, a few seconds after a change, pull to refresh on the Stock page, every 15 minutes in the background, and on a [UnifiedPush](https://unifiedpush.org) message if a distributor app is installed (no Google services).
- Movement history shows who made each movement.
- Low-stock notifications sent by the server (Admins and Editors by default, Viewers if they turn them on).
- Conflicts: the first change wins. Changes the server didn't accept are listed under "Changes not accepted", with "Keep mine" or the server's version.
- When an administrator replaces the server data, the phone saves an automatic backup of its own data, then downloads the new data.

---

## Roadmap

- Server mode: upload a phone's existing data as the first content of a new, empty server (today, joining needs an empty phone).

---

## How to build

Requirements: Android SDK 37, JDK 21 (auto-provisioned by Gradle), a device or emulator on API 26+. Android Studio is optional. Builds on Linux, Windows and macOS.

```
./gradlew :androidApp:assembleDebug       # debug APK
./gradlew :shared:testAndroidHostTest     # shared logic tests, JVM
```

Gradle finds the SDK through `ANDROID_HOME` or `sdk.dir` in `local.properties` (Android Studio writes it). Or open the root folder in Android Studio and run the `androidApp` configuration.

Local builds are named after the last git tag with `-dev` (e.g. `0.4.0-dev`), so fetch the tags.

Kotlin Multiplatform + Compose Multiplatform:

| Path | Content |
|---|---|
| `shared/src/commonMain` | All UI and logic |
| `shared/src/commonMain/composeResources` | Icons and strings (`values`, `values-fr`, `values-de`) |
| `androidApp` | Android entry point |
| `iosApp` | iOS entry point (not supported) |
| `docs/schema.dbml` | Database schema ([dbdiagram.io](https://dbdiagram.io) can draw it) |
| `docs/db-versions.md` | Database versions and their migrations |
| `docs/server-mode/02-app.md` | Server mode in the app: spec and open points |
| `docs/test-cases` | Merge test cases shared with the server |

Data model: catalogue (`category`, `attribute_definition`, `category_attribute`, `article`), physical stock (`location`, `item`), and `stock_movement`, append-only (stock = `SUM(quantity)`). UUID keys generated on the device, UTC timestamps, soft delete via `deleted_at`. Stock reviews use `stock_review` and `stock_review_line`. Server mode adds app-only tables (sync state, outbox, users, alerts, rejected changes), empty in standalone mode and never in a backup. Database version: 11.

---

## Contributing

Branch from `main`, open a pull request.

Commits follow [Conventional Commits](https://www.conventionalcommits.org):

```
<type>(<optional scope>): <imperative short description>
```

| Type | Use for |
|---|---|
| `feat` | New feature |
| `fix` | Bug fix |
| `docs` | Documentation only |
| `refactor` | Code change with no behavior change |
| `test` | Adding or fixing tests |
| `chore` | Build, dependencies, config |
| `style` | Formatting only |

Examples: `feat(scan): read NFC tag id`, `fix: keep selected tab on rotation`.

Code, comments and commit messages in English. Files in UTF-8.

---

## Releases

Tags are plain [SemVer](https://semver.org), no `v` prefix. Pushing a tag `X.Y.Z` runs [`.github/workflows/release.yml`](.github/workflows/release.yml): tests, signed release APK and Android App Bundle (AAB), then a GitHub release with the APK, its SHA-256 and notes generated by [git-cliff](https://git-cliff.org) from the commits ([`cliff.toml`](cliff.toml)). The AAB, for the Google Play Console, is not attached to the release: download it from the `aab` artifact of the workflow run. A tag with a suffix (`1.0.0-beta.1`) is published as a pre-release.

```
git tag 0.1.0
git push origin 0.1.0
```

`versionName` = tag, `versionCode` = `MAJOR*10000 + MINOR*100 + PATCH`. Local builds use the last tag + `-dev` and `versionCode` 1.

Required repository secrets (Settings > Secrets and variables > Actions):

| Secret | Content |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | Release keystore, base64-encoded |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore password |
| `ANDROID_KEY_ALIAS` | Key alias |
| `ANDROID_KEY_PASSWORD` | Key password |

### Google Play

The `play` job uploads the AAB of a stable tag (no suffix) to Google Play, with the mapping file and the release notes as "What's new". Pre-release tags are not uploaded: they share the `versionCode` of the final version, and Play refuses a `versionCode` twice. Without the secret below, the job is skipped with a warning and the GitHub release still runs.

One-time setup:

1. Upload the first AAB by hand in the Play Console (the API can't create the first release), and enable Play App Signing: the CI keystore becomes the upload key.
2. In Google Cloud, create a service account with a JSON key. In the Play Console, Users and permissions, invite its email with the release permissions for EasyStock.
3. Add the JSON key as the secret `PLAY_SERVICE_ACCOUNT_JSON`.

Optional repository variables (Settings > Secrets and variables > Actions > Variables):

| Variable | Default | Content |
|---|---|---|
| `PLAY_TRACK` | `internal` | `internal`, `alpha`, `beta` or `production` |
| `PLAY_STATUS` | `completed` | `completed` to roll out, `draft` while the app is not published yet (Play refuses `completed` then) |
| `PLAY_LANGUAGE` | `en-US` | Language of the "What's new" text, must be a language of the store listing |

Never commit the keystore. Losing it means users can't update the app anymore, keep a backup outside the repo.

---

## License

[MIT](LICENSE) © 2026 EasyStock contributors. Free to use, change and share, as long as the copyright notice is kept.


