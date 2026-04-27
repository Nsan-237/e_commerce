# 🛒 E-Commerce Complete Application

> A complete e-commerce application built with **HardWork** 😐, **Screams** 😭, **Patience**, **Flutter** 🤘, **Dart** 📝 and **Firebase** 🔥

---

## 👔 Investor Pitch & Demo Mode
> [!CAUTION]
> **Mobile Money Demo Constraints**
> The application is currently configured for investor demonstrations in a **Sandbox Environment**.
> - **We had to do this:** Cap all checkout API requests to **10 XAF** in `CheckoutController` (regardless of the actual cart total). The Campay Sandbox rejects any payload over 25 XAF (`400 Bad Request`). This ensures the live payment flow completes perfectly during pitches.
> - **We had to do this:** Restrict demonstrations to Sandbox test numbers only (`237677777777` for MTN, `237699999999` for Orange).
>
> **Transition to Production (`Go Live`)**: Once approved for commercial usage, these temporary constraints will be removed. The Campay API url will switch from `demo.campay.net` to `campay.net` and transaction payload caps will be lifted to process real currency across all valid user phone numbers.

---

## ✨ Features

- 🎨 Kick-Ass UI + Smooth UX
- 🛫 Onboarding
- 🔐 Authentication (Email/Password + Google Sign-In)
- 🔔 Notifications when landing on Home Screen
- 📦 Fetch Products from Firebase
- 🗂️ Filter Products by Category
- 🛒 Add to Cart & View Cart Items
- 💳 Order with Cash on Delivery
- 🛍️ Order Directly from Cart
- 📍 Add & Select Shipping Address
- 👕 Select Size & Color
- ✏️ Edit User Profile
- 💬 Support Chat via Tawk.to
- 📲 Local Notifications for Order Placed, New Deals & Products
- ⭐ Add Review when Order Status is Delivered

---

## 🗺️ Screens

| # | Screen |
|---|--------|
| 1 | Onboarding |
| 2 | Login |
| 3 | Forgot Password |
| 4 | OTP Screen |
| 5 | Register |
| 6 | Login Success |
| 7 | Complete Profile |
| 8 | OTP Verification |
| 9 | Home Page |
| 10 | Categories Section (Dynamic Tabs) |
| 11 | Product Details Views |
| 12 | Product Description Screen |
| 13 | Shipping Addresses List + Select Address |
| 14 | Add Shipping Address Screen |
| 15 | Show More |
| 16 | Filtered Show More Functionality |
| 17 | Reviews |
| 18 | Add Review Screen |
| 19 | Orders |
| 20 | Order Item Detail |
| 21 | Profile |
| 22 | Edit Profile Screen |
| 23 | Notifications |
| 24 | Settings |
| 25 | Support Chat |
| 26 | Bottom Navigation Bar |

---

## 📦 Packages Used

| Package | Version |
|---------|---------|
| `firebase_auth` | ^4.2.3 |
| `firebase_core` | ^2.4.0 |
| `firebase_storage` | ^11.0.9 |
| `firebase_messaging` | ^14.6.0 |
| `cloud_firestore` | ^4.3.0 |
| `flutter_local_notifications` | ^14.1.0 |
| `cached_network_image` | ^3.2.3 |
| `dio` | ^5.1.2 |
| `flutter_rating_bar` | ^4.0.1 |
| `flutter_stripe` | ^9.2.0 |
| `flutter_svg` | ^2.0.5 |
| `flutter_tawk` | ^0.1.0 |
| `font_awesome_flutter` | ^10.4.0 |
| `geocoding` | ^2.1.0 |
| `geolocator` | ^9.0.2 |
| `get` | ^4.6.1 |
| `get_it` | ^7.6.0 |
| `google_fonts` | ^4.0.3 |
| `google_sign_in` | ^6.1.0 |
| `http` | ^0.13.5 |
| `image_picker` | ^0.8.5 |
| `permission_handler` | ^10.2.0 |
| `provider` | ^6.0.2 |
| `shared_preferences` | ^2.1.1 |
| `uuid` | ^3.0.7 |
| `cupertino_icons` | ^1.0.2 |

---

## 🚀 Future Plans

- [ ] Bring Real Products Data
- [ ] Create Custom Backend
- [ ] Payments (Backend with TypeScript)
- [ ] GPT 4.0 + Allen Voice Integration (Backend with TypeScript)
- [ ] Google Maps Product Tracking (Backend with TypeScript)
- [ ] ShipRocket Shipping Service (Backend with TypeScript)

---

## 🎨 Design Credits

Splash, Login, Cart and Description Screen designs are inspired from the **Flutter Way** project.

- 📁 Repository: [E-Commerce Complete App – Flutter UI](https://github.com/abuanwar072/E-commerce-Complete-App-Flutter)
- ⭐ Please give the author a star!

---

## 🛠️ Getting Started

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Firebase project with Firestore, Auth, Storage and Messaging enabled

### Setup

```bash
# Clone the repository
git clone <your-repo-url>

# Navigate to project
cd e_commerce

# Install dependencies
flutter pub get

# Run the app
flutter run
```

> Make sure you have a valid `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) configured in your project.

---

## 📄 License

This project is open-source. Feel free to use and modify it — but please give credit where it's due! 🙏
