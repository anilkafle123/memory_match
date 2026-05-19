# Memory Match 🃏

A card-flipping memory game built with Flutter and Dart for CS5450 Mobile Programming — Exercise 2.

The player taps cards on a 4×4 grid to find matching emoji pairs. The game tracks moves and matched pairs, and shows a win banner once all 8 pairs are found. All card data is stored in a plain Dart list — no database used, as required by the exercise.

**GitHub:** https://github.com/anilkafle123/memory_match

---

## Features

| Feature | Description |
|---|---|
| 4×4 Card Grid | 16 cards (8 emoji pairs) in a responsive grid layout |
| Card Flip | Tap a card to reveal its emoji — animated with `AnimatedCrossFade` |
| Match Detection | Matching cards stay face-up with a green border |
| No Match | Non-matching cards flip back after a 900ms delay |
| Move Counter | Tracks how many times the player has flipped two cards |
| Pairs Counter | Shows matched pairs out of 8 |
| Win Banner | Animated banner appears when all 8 pairs are found |
| Restart | Reshuffles the deck and resets all counters |
| Rotation Survival | `ChangeNotifier` keeps game state across screen rotations |

---

## Screenshots

| Start | In Progress | Win |
|---|---|---|
| All cards face-down, 0 moves | Some pairs revealed | Win banner shown, all 8 pairs matched |

*(Screenshots taken on Android Emulator — API 35, Android 15)*

---

## Project Structure

The project was created using `flutter create memory_match` in IntelliJ IDEA. The following files were written manually inside `lib/`:

```
memory_match/
├── lib/
│   ├── main.dart            # App entry point — sets up MaterialApp with purple theme
│   ├── card_model.dart      # Data class for each card (id, emoji, color, isFlipped, isMatched)
│   ├── game_controller.dart # All game logic — shuffle, tap handling, match checking, win detection
│   ├── flip_card.dart       # Card widget with AnimatedCrossFade flip animation
│   └── game_screen.dart     # Main screen — AppBar, stats bar, 4×4 grid, win banner, restart button
├── pubspec.yaml             # Project config and Flutter SDK dependencies
└── android/                 # Android platform files (auto-generated)
```

---

## Architecture

The app follows a simple **Controller–View** pattern using `ChangeNotifier` for state management — similar to what Google recommends for small Flutter apps.

| Layer | Files | Responsibility |
|---|---|---|
| Model | `card_model.dart` | Data class holding card state (`isFlipped`, `isMatched`) |
| Controller | `game_controller.dart` | Holds card list, runs all game logic, notifies UI via `ChangeNotifier` |
| View | `game_screen.dart`, `flip_card.dart` | Reads state, sends tap events up via callbacks |

---

## How to Run

### 1. Install Flutter SDK

Download Flutter from [flutter.dev](https://flutter.dev/docs/get-started/install). For Mac with an Intel chip, download the x64 version. Extract it to your home folder and add it to your PATH:

```bash
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.zshrc
source ~/.zshrc
```

Verify the install:

```bash
flutter doctor
```

### 2. Install IntelliJ Plugins

Open IntelliJ IDEA → **Settings → Plugins → Marketplace** → search **Flutter** → click **Install**. The Dart plugin installs automatically. Restart when prompted.

### 3. Get the Project

Clone the repo or download the source, then open the `memory_match` folder in IntelliJ:

```
File → Open → select the memory_match folder
```

Once IntelliJ finishes indexing, run in the built-in terminal:

```bash
flutter pub get
```

### 4. Start the Android Emulator

Open Android Studio → **Device Manager** → click the green Play button next to your emulator. Wait about a minute for it to fully boot.

### 5. Run the App

```bash
flutter run -d emulator-5554
```

The app will install and launch automatically on the emulator.

**Quick test in Chrome (no emulator needed):**

```bash
flutter run -d chrome
```

---

## Environment

| Tool | Version |
|---|---|
| IDE | IntelliJ IDEA 2026.1.1 |
| Flutter SDK | 3.41.9 stable |
| Dart SDK | Included with Flutter 3.x |
| Emulator | sdk gphone64 x86_64, API 35 (Android 15) |
| macOS | 15.7.3 darwin-x64 |

---

## Dependencies

Only Flutter's standard packages are used — no third-party libraries:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
```
