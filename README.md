# Spend Summary Screen

A Flutter spend-summary assignment built with hardcoded mock data only. No backend is used.

## Features

- Monthly spend overview with budget, remaining amount, and animated progress bar
- Glassmorphism header card with indigo gradient and live budget tracking
- Horizontal category cards with animated selected state and accent color glow
- Recent transactions preview limited to 10 items on the home screen
- `View all` flow to a separate full-transactions screen with 57 mock entries grouped by day
- Floating action button with a polished bottom-sheet placeholder for adding an expense

## Project Structure

```text
lib/
├── app.dart
├── main.dart
├── data/
│   └── mock_spend_data.dart
├── models/
│   ├── spend_category.dart
│   └── spend_transaction.dart
├── screens/
│   ├── all_transactions_screen.dart
│   └── home_screen.dart
├── theme/
│   └── spend_summary_theme.dart
└── widgets/
    ├── category_item.dart
    ├── header_card.dart
    ├── recent_transactions_section.dart
    └── transaction_item.dart
```

## Tech

- Flutter
- Dart
- `google_fonts` — DM Sans typeface
- `intl` — Indian locale currency formatting (`en_IN`, ₹)

## Run

```bash
flutter pub get
flutter run
```

## Screenshots

<p align="center">
  <img src="assets/image1.png" alt="All Transactions" width="260"/>
  <img src="assets/image2.png" alt="Spend Summary Home" width="260"/>
  <img src="assets/image3.png" alt="Recent Transactions" width="260"/>
</p>

## AI Tools Used

- Claude (Anthropic) for UI redesign, widget refactoring, and code generation

## Time Taken

- ~2.5 hours