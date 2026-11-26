# Bleed Out Spot

*Chronicle of the fallen.* An iOS app for recording where you "died", with a location, a cause of death, and whispers (comments) from others.

## Status

Early development. The app and API are still the starter templates from Xcode and Vapor, and the features below exist only as HTML mockups.

## Planned features

- **Feed** of recorded deaths
- **New post** with an image, location name, cause of death, and time of death
  - A blank location name falls back to coordinates
  - A blank cause of death is chosen by fate
- **Whispers** (comments) on each post
- **Location details** with an option to open the spot in Maps
- **Profiles** listing a person's recorded deaths

## Project structure

| Path | Contents |
|---|---|
| `BleedOutSpot/` | iOS app (SwiftUI, SwiftData) |
| `BleedOutSpotAPI/` | Backend API (Vapor, Fluent, SQLite) |
| `bleed-out-spot-mock.html` | Screen mockups |
| `bleed-out-spot-prototype.html` | Prototype |

## Requirements

- Xcode with the iOS 26.2 SDK or later
- Swift 6.3 or later (for the API)
- Docker (optional)

## Running the iOS app

```bash
open BleedOutSpot/BleedOutSpot.xcodeproj
```

Choose an iPhone or iPad simulator in Xcode, then press **Cmd+R**.

## Running the API

From the `BleedOutSpotAPI/` folder, create the database tables:

```bash
swift run BleedOutSpotAPI migrate
```

Start the server:

```bash
swift run
```

The server listens on <http://localhost:8080> by default.

Run the tests:

```bash
swift test
```

### With Docker

From the `BleedOutSpotAPI/` folder:

```bash
docker compose build
```

```bash
docker compose up app
```
