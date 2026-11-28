# Fruits Hub Dashboard

A Flutter administration dashboard for the Fruits Hub e-commerce application. It provides store-management functionality for working with product information and customer orders, with Firebase and Supabase services used by the application.

## 1. Project overview

The dashboard is intended for store administrators who need to manage the catalogue and order workflow from a dedicated application.

### Main features

- Dashboard landing screen.
- Product-management flow, including product information and image selection.
- Product image storage through Supabase Storage.
- Firebase initialization and Firestore integration.
- Customer-order listing and order-management flows.
- Order filtering and status-management functionality.

## 2. Screenshots and demo

![E_commerce app](E_commerce%20app.png)

## 3. Technologies and versions

The following values are taken from `pubspec.yaml`. Version values are dependency constraints, not necessarily the exact versions resolved in `pubspec.lock`.

| Technology / package | Version constraint |
|---|---:|
| Flutter | Flutter SDK |
| Dart SDK | `^3.12.2` |
| `flutter_bloc` | `^9.1.1` |
| `firebase_core` | `^4.13.0` |
| `cloud_firestore` | `^6.8.0` |
| `firebase_storage` | `^13.4.6` |
| `supabase_flutter` | `^2.17.2` |
| `image_picker` | `^1.2.3` |
| `get_it` | `^9.2.1` |
| `dartz` | `^0.10.1` |
| `cached_network_image` | `^4.0.3` |
| `skeletonizer` | `^2.1.3` |
| `modal_progress_hud_nsn` | `^0.5.1` |
| `path` | `^1.9.1` |

## 4. Requirements and dependencies

- Flutter SDK with a Dart SDK compatible with `^3.12.2`.
- Android Studio with an Android SDK, or Xcode for iOS development.
- A Firebase project configured for the platforms you want to run.
- A Supabase project with the storage bucket and access configuration expected by the app.
- Internet access for Firebase and Supabase services.

## 5. Installation and run

```bash
git clone https://github.com/mariev-asheaa/fruits_e_commerce_dashboard.git
cd fruits_e_commerce_dashboard
flutter pub get
```

Configure Firebase and Supabase for your own projects, then run:

```bash
flutter run
```

To build a release APK:

```bash
flutter build apk --release
```

## 6. Environment variables and secrets

### Firebase

The project initializes Firebase using `lib/firebase_options.dart`. If you are configuring your own Firebase project, generate the platform configuration for that project and replace the existing configuration as appropriate.

### Supabase

Supabase initialization and storage setup are handled by `SupaBaseStorgeService` in `lib/core/services/supabase_stoarge.dart`.

Use the Supabase project URL and the appropriate client key required by that service. Do not put a Supabase service-role key in a Flutter client application. Keep private credentials out of Git and configure database and storage access policies securely.

The repository does not declare a `.env` file or a standard environment-variable list in `pubspec.yaml`. Check the Supabase service configuration in the source before running the app.

## 7. How to use the application

1. Configure the Firebase and Supabase projects.
2. Launch the dashboard.
3. Open the product-management section to add or update product information.
4. Select product images where required.
5. Open the orders section to review orders and use the available order-management actions.

The exact administrator access flow depends on the backend and application configuration.

## 8. Tests

Run the Flutter test suite:

```bash
flutter test
```

A Flutter test entry point is present at `test/widget_test.dart`. Add or extend focused tests for product creation, image upload handling, order retrieval, filtering, and order-status updates as those flows are developed.
