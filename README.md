# 🎲 Dice Roll

A simple, responsive two-dice game built with Flutter. Roll the dice, hit double 1 or double 6, and score as many points as you can in 5 turns.

## 🎲 Dice Faces

<p align="center">
  <img src="assets/images/dice1.png" alt="Dice 1" width="70">
  <img src="assets/images/dice2.png" alt="Dice 2" width="70">
  <img src="assets/images/dice3.png" alt="Dice 3" width="70">
  <img src="assets/images/dice4.png" alt="Dice 4" width="70">
  <img src="assets/images/dice5.png" alt="Dice 5" width="70">
  <img src="assets/images/dice6.png" alt="Dice 6" width="70">
</p>

## ✨ Features

- Random roll of two dice
- Score and remaining turns shown on screen
- Game over message with your final score
- Reset button to start a new game
- Responsive layout for portrait, landscape, tablet and desktop

## 📏 Game Rules

| Roll               | Points |
| ------------------ | ------ |
| Double 1 (1 and 1) | +10    |
| Double 6 (6 and 6) | +10    |
| Anything else      | 0      |

- Each game has **5 turns**.
- Every roll uses 1 turn.
- When no turns are left, the **Roll** button is disabled. Tap **Reset** to play again.

## 🚀 Getting Started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.

1. Clone this repository and open the project folder.
2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app:

   ```bash
   flutter run
   ```

## 📁 Project Structure

```
├── assets/
│   └── images/          # dice1.png to dice6.png
├── lib/
│   └── main.dart        # app UI and game logic
├── screenshots/         # images used in this README
└── pubspec.yaml
```

## 🛠️ Built With

- Flutter
- Dart

## 👤 Author

**Talha**
