# Flutter BLoC Demo App

## Features

### Expense Tracker

Ausgaben-Tracking App mit vollständigem CRUD:

- Ausgaben hinzufügen (Betrag, Beschreibung, Kategorie, Datum)
- Ausgaben löschen
- Filter nach Kategorie

## Architektur

Feature-basierte Ordnerstruktur mit BLoC Pattern:

```
lib/
  features/
    counter/
      bloc/        # Event, State, BLoC
      screens/
    expenses/
      bloc/        # Event, State, BLoC
      model/       # Expense, ExpenseCategory
      screens/
      widgets/     # AddExpenseSheet
```

Jedes Feature ist in sich geschlossen mit eigenem BLoC, Models und UI.

## State Management

Verwendetes Pattern: **BLoC** (`flutter_bloc ^9.1.1`)

- Events als `sealed class` für exhaustive Switch-Statements
- States und Models vollständig immutable (`final`)
- `copyWith` für State-Übergänge
- `BlocBuilder` für UI-Rebuilds, `BlocSelector` für selektive Rebuilds
- `MultiBlocProvider` in `main.dart`

## Dependencies

| Package        | Zweck                       |
|----------------|-----------------------------|
| `flutter_bloc` | BLoC State Management       |
| `uuid`         | Eindeutige IDs für Expenses |
| `intl`         | Datumsformatierung          |

## Voraussetzungen

- Flutter SDK `^3.11.0`
- Dart SDK `^3.11.0`

```bash
flutter pub get
flutter run
```
