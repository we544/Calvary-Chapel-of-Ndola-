# Calvary Chapel Ndola — Flutter Mobile App

A full-featured mobile app for Calvary Chapel of Ndola, Zambia.

## Screens

| Screen | Description |
|--------|-------------|
| **Home** | Hero banner, quick-access grid, scripture of the week |
| **Sermons** | Audio player with Now Playing bar, sermon list |
| **Bible Reading** | Daily reading plan with checkboxes, progress saved locally |
| **Events** | Weekly services & monthly ministry schedule with announcements |
| **Ministries** | Expandable cards for all 5 ministries |
| **Visit Us** | Map placeholder, tap-to-open Google Maps, call & email buttons |
| **Contact** | Full validated contact form with success state |

## Setup

### 1. Prerequisites
- Flutter SDK ≥ 3.0.0 — https://flutter.dev/docs/get-started/install
- Android Studio or VS Code with Flutter extension
- A physical Android/iOS device or emulator

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Run the app
```bash
flutter run
```

## Key Packages Used

| Package | Purpose |
|---------|---------|
| `just_audio` | Sermon audio playback |
| `audio_session` | Audio focus management |
| `url_launcher` | Open Maps, Phone, Email |
| `shared_preferences` | Save Bible reading progress |
| `http` | Contact form API calls |

## Connecting Real Sermon Audio

In `lib/screens/sermons_screen.dart`, each `Sermon` has an `audioUrl` field.
To enable real playback with `just_audio`:

```dart
import 'package:just_audio/just_audio.dart';

final player = AudioPlayer();
await player.setUrl('https://your-server.com/sermons/matthew5.mp3');
player.play();
```

Replace the `_togglePlay` mock in `SermonsScreen` with real player calls.

## Contact Form

The contact form currently simulates a send with a 2-second delay.
To connect it to a real backend, replace the `Future.delayed` in 
`_ContactScreenState._submit()` with an HTTP POST:

```dart
final response = await http.post(
  Uri.parse('https://your-api.com/contact'),
  body: {
    'name': _nameCtrl.text,
    'email': _emailCtrl.text,
    'message': _messageCtrl.text,
  },
);
```

## Church Details to Update

Search for and replace these placeholders with real values:
- `church@calvary.zm` — real email address
- `+260XXXXXXXXX` — real phone number
- `Dolla Hill, Ndola, Zambia` — confirm exact address for Maps link

## Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Navy Blue | `#003366` | Primary / AppBar / Header |
| Sky Blue | `#0077CC` | Gradient / Accents |
| Accent Blue | `#0055AA` | Buttons, links |

## Folder Structure

```
lib/
├── main.dart                 ← App entry, navigation
└── screens/
    ├── home_screen.dart
    ├── sermons_screen.dart   ← Audio player
    ├── bible_screen.dart     ← Reading plan
    ├── events_screen.dart    ← Events & announcements
    ├── ministries_screen.dart
    ├── contact_screen.dart   ← Contact form
    └── visit_screen.dart     ← Map + directions
```
