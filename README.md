# Flutter E-Commerce App

A Flutter-based e-commerce application that allows users to browse products, view product details, and add items to a shopping cart.

## Features

- Fetching products from REST API
- Displaying product list
- Product detail page
- Add/remove products from cart
- Local data storage
- Navigation between screens
- State management with setState
- Responsive UI

## Technologies

- Flutter
- Dart
- REST API
- HTTP
- Shared Preferences
- Material Design

## Project Structure

```text
lib/
│
├── components/
│   ├── product_card.dart
│   └── mini_product_card.dart
│
├── models/
│   └── product_model.dart
│
├── screens/
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
│
├── services/
│   ├── api_service.dart
│   └── local_storage_service.dart
│
└── main.dart
```

## Flutter Version

Flutter 3.44.5

## Prerequisites

- Flutter SDK installed
- A connected device or emulator

## Installation & Running

1. Clone the repository:
```bash
git clone https://github.com/damladalkilic/flutter-ecommerce-app.git
```

2. Navigate to the project directory:
```bash
cd flutter-ecommerce-app
```

3. Install dependencies:
```bash
flutter pub get
```

4. Run the application:
```bash
flutter run
```

## Screenshots

<p>
  <img src="screenshots/login_screen.png" width="250"/>
  <img src="screenshots/home_screen.png" width="250"/>
  <img src="screenshots/product_detail_screen.png" width="250"/>
</p>

<p>
  <img src="screenshots/cart_screen.png" width="250"/>
  <img src="screenshots/empty_cart_screen.png" width="250"/>
</p>