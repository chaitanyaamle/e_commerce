# E-Commerce Store (Flutter)

A simple Flutter e-commerce application built with **Clean Architecture**, **BLoC** (`flutter_bloc`), and **GetIt** dependency injection, consuming the Fake Store REST API.

## Features

- **Product Listing**
  - Fetches products from `https://fakestoreapi.com/products`
  - Displays products in a responsive grid
  - Real-time search by product title or category
  - Pull-to-refresh and error retry support
- **Product Details**
  - Displays product image, category, rating, price, and description
  - Add-to-cart action with live cart badge count synced across screens
- **Shopping Cart**
  - Add and remove products
  - Increase and decrease item quantities
  - Automatic line subtotal and total price calculation
  - Shared cart state maintained across screens via `CartBloc`
- **Checkout & Order Confirmation**
  - Customer details form (Full Name, Email, Phone Number, Shipping Address)
  - Input validation for all fields
  - Mock order placement via `PlaceOrder` use case and `OrderRepositoryImpl`
  - Order confirmation screen with generated order ID, shipping details, items, and total paid

## Architecture & Project Structure

The project follows Clean Architecture organized by feature (`products`, `cart`, `checkout`):

```text
lib/
├── core/
│   ├── constants/        # API endpoints
│   ├── di/               # GetIt service locator (injection_container.dart)
│   ├── error/            # Exceptions and Failure types
│   ├── theme/            # Material 3 AppTheme
│   └── utils/            # Sealed Result<T> helper
├── features/
│   ├── products/
│   │   ├── data/         # ProductModel, ProductRemoteDataSource, ProductRepositoryImpl
│   │   ├── domain/       # Product entity, ProductRepository, GetProducts use case
│   │   └── presentation/ # ProductBloc, ProductListPage, ProductDetailPage, widgets
│   ├── cart/
│   │   ├── domain/       # CartItem entity
│   │   └── presentation/ # CartBloc, CartPage, CartItemTile, CartBadgeButton
│   └── checkout/
│       ├── data/         # OrderRepositoryImpl (mock order placement)
│       ├── domain/       # CustomerDetails, Order, OrderRepository, PlaceOrder use case
│       └── presentation/ # CheckoutBloc, CheckoutPage, OrderConfirmationPage
└── main.dart
```

## Tech Stack

- **State Management:** `flutter_bloc`, `equatable`
- **Dependency Injection:** `get_it`
- **Networking:** `dio`

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.14.0`)
- Android Studio / VS Code with Flutter & Dart plugins
- An Android/iOS emulator or physical device

## Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd e_commerce
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Notes

- This application is built for demonstration and assignment purposes.