# Changelog

All notable changes to this project will be documented in this file.

---

## [1.5.0] — 2026-04-12

### 💳 Checkout & Real Mobile Money Integration (Campay)
- **Checkout Screen**: New dedicated checkout page with order summary, shipping address preview, and payment method selection.
- **Orange Money (OM)**: Real Campay API integration — pushes a USSD prompt to the user's phone for PIN confirmation.
- **MTN Mobile Money (MoMo)**: Same real Campay flow for MTN MoMo payments.
- **Cash on Delivery (COD)**: Still supported as a payment option.
- **CampayService**: New HTTP service (`lib/core/services/campay_service.dart`) handles token auth, payment requests, and status polling via the Campay REST API.
- **Processing Overlay**: Shows real-time status messages ("Sending payment request...", "Check your phone and enter your PIN...") during the payment flow.
- **Phone Auto-Fill**: Mobile Money phone number input auto-fills from the user's profile.
- **Updated Flow**: Cart → Shipping Address → **Checkout** → Order Placed

> [!CAUTION]
> **Investor Demo Mode Active**: The current Mobile Money integration is using Campay's Sandbox environment so no real funds are transferred during demonstrations.
> - **We had to do this**: Limit the API transaction payload explicitly to **10 XAF** in `CheckoutController` (regardless of actual cart total) to comply with the Sandbox's strict 25 XAF maximum envelope limit and avoid `400 Bad Request` API errors.
> - **We had to do this**: Limit usage exclusively to Sandbox test numbers (`237677777777` for MTN, `237699999999` for Orange).
> - **Go Live Requirement**: When deploying to production and processing actual consumer payments, the 10 XAF override must be removed, and the Campay Base URL must switch from `demo.campay.net` to `campay.net` with Live API credentials.

---

## [1.4.0] — 2026-04-11

### 🔥 Firestore Database Migration
- **Live Product Stream**: `ProductController` now streams all products from the Firestore `products` collection in real-time. No more static `MockData.products`.
- **User-Scoped Orders**: `OrderController` reads and writes orders from `users/{uid}/orders` in Firestore. Each user sees only their own order history, persisted across devices.
- **User Addresses in Firestore**: `ProfileController` now streams addresses from `users/{uid}/addresses`. Adding/removing an address syncs to Firestore instantly.
- **One-Time Seeder**: Added `FirestoreSeeder.seedProducts()` — a debug-only, idempotent utility that uploads all 12 mock products to Firestore on first launch.
- **Serialization**: Added `toJson()`/`fromJson()` to `ReviewModel`, `AddressModel`, and `OrderModel` for full Firestore compatibility.
- **Loading States**: Home screen products grid and Orders screen now show a `CircularProgressIndicator` while waiting for the first Firestore snapshot.
- **Auth-Reactive**: `OrderController` and `ProfileController` use `ever()` to automatically reload when the logged-in user changes (login/logout).

---

## [1.3.0] — 2026-04-06

### 🌍 Localization & Currency Support
- **Multi-language Engine**: Implemented GetX Translations supporting English and French.
- **FCFA (XAF) Support**: Added West African CFA franc as a selectable currency.
- **Dynamic Price Formatting**: All prices now update automatically based on the selected currency (e.g., handling the FCFA suffix and formatting).
- **Default Settings**: Set FCFA as the default currency for new users while maintaining the ability to switch.

### 🎨 UI Enhancements
- **Localized Settings**: Fully translated the Settings and Preferences screens.
- **Product Details**: Added a missing price display to the Product Detail screen.
- **Global Refactor**: Updated Home, Cart, Orders, and Search screens to use the new localization and currency system.
- **Optimization**: Disabled Device Preview on mobile/desktop to show real UI, keeping it enabled for Web only.

---

## [1.2.0] — 2026-04-06

### 🚀 Firebase & Web Integration
- **Improved Registration Flow**: Added independent error handling for Firestore during sign-up to ensure users are always redirected to the login page.
- **Web Google Sign-In Support**: Configured `GoogleSignIn` with Web Client ID support and added the required meta tag in `web/index.html` to prevent startup crashes on Chrome.
- **Lint & Deprecation Fixes**: Globally migrated `withOpacity` to `withValues` and resolved 24+ code analysis warnings.

### 🎨 UI & Layout Fixes
- **Login Screen Overflow**: Replaced the footer `Row` with a `Wrap` widget to prevent horizontal overflow on small screens and mobile emulators.

---

## [1.1.0] — 2026-03-25

### 🎨 Profile Enhancements
- **Profile Image Picker**: Users can now change their profile photo via camera or gallery (bottom sheet picker)
- **Real Profile Editing**: Save button now actually persists name, email, phone, bio, and avatar changes
- **Green Online Indicator**: Profile screen shows a glowing green dot on the avatar + "Online" text label
- **Remove Photo**: Option to remove the current profile picture

### 🔧 Environment Fixes
- Fixed Gradle network errors by adding `-Djava.net.preferIPv4Stack=true` to `gradle.properties`
- Configured Flutter Android SDK path for device detection
- Resolved Flutter startup lock issues

### Files Changed
- `lib/features/profile/screens/edit_profile_screen.dart` — Full rewrite with image picker & save logic
- `lib/features/profile/screens/profile_screen.dart` — Added online indicator & dynamic avatar
- `android/gradle.properties` — Added IPv4 preference for Gradle

---

## [1.0.0] — 2026-03-23

### 🚀 Initial Build — Complete E-Commerce App

**25+ screens, 6 controllers, 6 models, mock data**

#### Auth (8 screens)
- Onboarding (3-page intro with smooth page indicator)
- Login, Register, Forgot Password
- OTP Entry & 6-digit Verification
- Login Success (animated)
- Complete Profile

#### Home & Products (6 screens)
- Home Page (banners, featured products, category strip)
- Product Detail, Product Description
- Show More, Filtered by Category
- Search Screen

#### Cart & Orders (5 screens)
- Cart (swipe to delete, quantity controls)
- Shipping Address List + Select
- Add Shipping Address
- Orders List, Order Detail

#### Profile & Settings (4 screens)
- Profile Menu, Edit Profile
- Settings (notifications & dark mode toggles)
- Bottom Navigation Bar (MainScreen)

#### Reviews, Notifications & Support (3 screens)
- Notifications Screen
- Add Review Screen
- Support Chat (mock auto-reply)

### Architecture
- **State Management**: GetX with `InitialBinding`
- **Routing**: Named routes via `app_routes.dart` + `app_pages.dart`
- **Theme**: Material 3, orange primary (`#E07B54`), pill-style inputs
- **Structure**: Feature-first (`features/auth/`, `features/home/`, etc.)

### Packages
| Package | Purpose |
|---------|---------|
| `get` | State management & navigation |
| `google_fonts` | Typography |
| `cached_network_image` | Image caching |
| `image_picker` | Profile photo |
| `shared_preferences` | Local storage |
| `flutter_rating_bar` | Star ratings |
| `smooth_page_indicator` | Onboarding dots |
| `flutter_local_notifications` | Local alerts |
| `dio` | HTTP client |
| `uuid` | Unique IDs |
| `intl` | Date formatting |

---

## Upcoming

- [ ] Local Notifications (order placed, deal alerts)
- [ ] Tawk.to Live Support Chat
- [ ] Stripe Payment Integration
- [ ] Checkout Screen
