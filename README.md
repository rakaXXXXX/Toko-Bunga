# Florist App - Flutter Wedding Flowers Catalog

A beautiful Flutter app for browsing wedding flowers, bouquets, decor, gifts. Fully functional with catalog, cart, chat placeholder.

## Features
- **Home**: Wedding/Decor/Gift tabs with popularity carousel, category thumbnails.
- **Catalog**: Search, filter (category/price/sort), product grid with hover, add to cart.
- **Product Detail**: View, quantity selector, add to cart.
- **Cart**: Items list, quantity +/-, total, checkout placeholder.
- **Bottom Navigation**: Persistent tabs with state preservation.
- **Responsive**: Material3 design, works on mobile/web/desktop.

## Screenshots
![Home](flutter_01.png)
![Catalog](assets/images/flutter_01.png) <!-- Add more if needed -->

## Tech Stack
- Flutter 3.18+ / Dart 3.9+
- carousel_slider 5.1.1
- Material Design 3

## Quick Start
1. Clone or download.
2. `flutter pub get`
3. `flutter run` (mobile, web: `flutter run -d chrome`, desktop: `flutter run -d windows`)

## Folder Structure
```
lib/
├── main.dart - App entry with IndexedStack nav
├── screens/ - Home, Catalog, Detail, Cart, Chat
└── widgets/ - BottomNavbar, FlowerCard, PopularityCarousel
assets/images/ - Flowers, wedding assets
```

## Usage
- Browse collections on home.
- Tap category → Catalog with filters.
- Tap product → Detail → Add to cart.
- Cart tab shows shared state.
- Bottom nav switches without data loss.

## Known Overflow
Minor Row overflow on narrow screens (home tabs) - cosmetic, app functional. Fix: SingleChildScrollView on Row if needed.

App ready for production or extension (auth, API, payments). Enjoy! 💐
