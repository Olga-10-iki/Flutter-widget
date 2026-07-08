# Quick Brew DropdownButton Demo

## Widget Description

This project demonstrates the Flutter **DropdownButton** widget. It allows users to select one item from a list.

## Real World use Case

This app is a simple coffee shop ordering app. Users can choose a drink from a dropdown menu and the selected drink is displayed on the screen.

## How to Run

1. Clone or download this project.
2. Open it in Visual Studio Code or Android Studio.
3. Run the following commands:

```bash
flutter pub get
flutter run
```

## DropdownButton Properties used

### 1. hint

```dart
hint: const Text('Select a drink'),
```

Displays a message before the user selects a drink.

### 2. items

```dart
items: drinks.map((drink) {
```

Creates the list of drinks shown in the dropdown menu.

### 3. value

```dart
value: selectedDrink,
```

Keeps track of the drink selected by the user.

## Screenshot

![Quick Brew App](screenshot.png)
