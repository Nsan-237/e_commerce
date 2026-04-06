# Changelog

All notable changes to this project will be documented in this file.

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
- **Branding**: Added "Developed by Devtool237" attribution to Login and Profile screens.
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

- [ ] Firebase Authentication (replace mock auth)
- [ ] Local Notifications (order placed, deal alerts)
- [ ] Tawk.to Live Support Chat
- [ ] Stripe Payment Integration
- [ ] Checkout Screen
