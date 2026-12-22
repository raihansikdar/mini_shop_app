# Mini Shop

A Flutter shopping app demo powered by the [DummyJSON Products API](https://dummyjson.com/docs/products). It includes product browsing, category filtering, search, product details, a persistent cart, checkout screens, light and dark themes, and offline handling.

## APK

[Download the Android APK](https://drive.google.com/file/d/1WmWRinjbvkSHXfrxHcwZZPdAflPc2GMF/view?usp=sharing)

## Demo video

[Watch the app demo](https://drive.google.com/file/d/1Z4GuraoXa1n0r2oG8yJSECKWOwWW6en8/view?usp=sharing)

## Screenshots

### Light theme

<p>
  <img src="screenshots/img.png" width="140" alt="Light theme home screen" />
  <img src="screenshots/img_1.png" width="140" alt="Light theme product details" />
  <img src="screenshots/img_2.png" width="140" alt="Light theme cart" />
  <img src="screenshots/img_3.png" width="140" alt="Light theme checkout" />
  <img src="screenshots/img_4.png" width="140" alt="Light theme order confirmation" />
  <img src="screenshots/img_5.png" width="140" alt="Light theme search" />
  <img src="screenshots/img_6.png" width="140" alt="Light theme search with a query" />
</p>

### Dark theme

<p>
  <img src="screenshots/img_7.png" width="140" alt="Dark theme home screen" />
  <img src="screenshots/img_8.png" width="140" alt="Dark theme product details" />
  <img src="screenshots/img_9.png" width="140" alt="Dark theme cart" />
  <img src="screenshots/img_10.png" width="140" alt="Dark theme checkout" />
  <img src="screenshots/img_11.png" width="140" alt="Dark theme order confirmation" />
  <img src="screenshots/img_12.png" width="140" alt="Dark theme search" />
  <img src="screenshots/img_13.png" width="140" alt="Dark theme search with a query" />
  <img src="screenshots/img_14.png" width="140" alt="Dark theme search interaction" />
</p>

### Offline states

<p>
  <img src="screenshots/img_15.png" width="140" alt="Light theme home with offline notice" />
  <img src="screenshots/img_16.png" width="140" alt="Light theme offline screen" />
  <img src="screenshots/img_17.png" width="140" alt="Dark theme home with offline notice" />
  <img src="screenshots/img_18.png" width="140" alt="Dark theme home while offline" />
  <img src="screenshots/img_19.png" width="140" alt="Offline screen in dark theme" />
</p>

## Requirements

- Flutter **3.47.5** (pinned in `.fvmrc`)
- Dart SDK **3.13.4 or later**, as specified by `pubspec.yaml`
- Android Studio or another Flutter-supported IDE with an Android device/emulator configured

## Run locally

From the project root:

```bash
fvm flutter pub get
fvm flutter run
```

If Flutter 3.47.5 is already active without FVM, use:

```bash
flutter pub get
flutter run
```

## Verification

Static analysis was run with Flutter Analyzer:

```bash
flutter analyze
```

## State management

The app uses **Riverpod** (`flutter_riverpod`). Providers expose feature state to the screens, and `StateNotifier` classes handle actions such as fetching products, searching, changing categories, and updating the cart. Screens watch only the providers they need, so async loading, data, and error states can drive the relevant UI. Riverpod also keeps repository dependencies injectable through providers.

The cart is persisted locally with `shared_preferences`; the saved cart is restored before `runApp` so it is available on the first screen build.

## Packages

| Package | Purpose | Type |
| --- | --- | --- |
| `flutter_riverpod` | App and feature state management | App |
| `dio` | HTTP requests | App |
| `pretty_dio_clean_logger` | Readable network logs | App |
| `connectivity_plus` | Connection status updates | App |
| `shared_preferences` | Persisted theme and cart data | App |
| `go_router` | App navigation | App |
| `flutter_screenutil` | Responsive sizing | App |
| `carousel_slider` | Autoplay image carousels | App |
| `cached_network_image` | Cached remote product images | App |
| `shimmer` | Loading placeholders | App |
| `gap` | Spacing widgets | App |
| `text_component` | Shared text styling component | App |
| `flutter_gen` | Generated asset references | App |
| `cupertino_icons` | Cupertino icon assets | App |
| `animated_theme_switcher` | Declared; not currently imported directly | App |
| `flutter_colorful_search` | Declared; not currently imported directly | App |
| `raihan_cli` | Declared; not currently imported directly | App |
| `flutter_test` | Flutter test support | Development |
| `build_runner` | Code generation runner | Development |
| `flutter_gen_runner` | Asset code generation | Development |
| `flutter_lints` | Dart and Flutter lint rules | Development |

## Project structure

```text
lib/
|-- app/                    # Root application widget and app setup
|-- config/routes/          # GoRouter configuration and route paths
|-- core/
|   |-- api_end_points/     # API endpoint definitions
|   |-- component/          # Shared UI components
|   |-- exception/          # App and connectivity exceptions
|   |-- local_storage/      # SharedPreferences-backed settings and cart
|   |-- services/           # Network, connectivity, and auth services
|   `-- utility/            # Theme, colors, and shared extensions
|-- features/
|   |-- cart/               # Cart, checkout, and order confirmation
|   |-- category/           # Category list and category products
|   |-- home/               # Product feed, pagination, and home UI
|   |-- product_details/    # Product details data and UI
|   `-- search/             # Product search data and UI
|-- gen/                    # Generated asset and font references
`-- main.dart               # Flutter entry point
assets/                     # Fonts, images, and animations
screenshots/                # App screenshots used above
```

Feature folders generally separate models, repositories, Riverpod providers/notifiers, and views/widgets.

## Incomplete or demo-only areas

- Checkout and order confirmation are local demo flows; there is no payment gateway or order submission API.
- Product pagination is implemented for the home All Products feed. Search and category result lists do not currently load additional pages.
- Product and category content depends on the DummyJSON service; there is no local product catalogue cache for offline browsing.
- Authentication-related service scaffolding exists, but the shopping flow does not include a complete sign-in/account experience.
