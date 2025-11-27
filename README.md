# 🛒 E-Commerce Flutter App

A modern, elegant e-commerce mobile application built with Flutter. Features a clean UI design with smooth animations and a complete shopping experience.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)

## ✨ Features

- 🏪 **Browse Shops** - Explore various grocery stores and supermarkets
- 🔍 **Search & Filter** - Find products easily with search and category filters
- 🛍️ **Shopping Cart** - Add items, manage quantities, and checkout
- 📍 **Location Services** - Google Maps integration for delivery address
- 🔐 **Authentication** - Firebase authentication with phone verification
- 💳 **Multiple Payment Options** - Cash on delivery, credit card, wallet
- 📦 **Order Tracking** - Track your orders and order history
- 🌙 **Modern UI** - Clean, elegant design with smooth animations

## 📱 Screenshots

<p align="center">
  <img src="screenshots/explore.png" width="200" alt="Explore"/>
  <img src="screenshots/shop_items.png" width="200" alt="Shop Items"/>
  <img src="screenshots/cart.png" width="200" alt="Cart"/>
  <img src="screenshots/checkout.png" width="200" alt="Checkout"/>
</p>

| Screen | Description |
|--------|-------------|
| **Explore** | Browse grocery stores and categories |
| **Shop Items** | View products with modern card design |
| **Cart** | Manage items and quantities |
| **Checkout** | Select delivery time, address, and payment |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=2.17.0 <4.0.0)
- Dart SDK
- Android Studio / VS Code
- Firebase account
- Google Maps API key

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/e_commerce.git
   cd e_commerce
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication (Phone), Realtime Database, and Storage
   - Run FlutterFire CLI to configure:
     ```bash
     dart pub global activate flutterfire_cli
     flutterfire configure
     ```
   - This will generate `lib/firebase_options.dart` with your credentials

4. **Configure Google Maps**
   - Get an API key from [Google Cloud Console](https://console.cloud.google.com/)
   - Enable Maps SDK for Android and iOS
   - Add your API key:
     - **Android**: `android/app/src/main/AndroidManifest.xml`
       ```xml
       <meta-data android:name="com.google.android.geo.API_KEY"
                  android:value="YOUR_GOOGLE_MAPS_API_KEY"/>
       ```
     - **iOS**: `ios/Runner/AppDelegate.swift`
       ```swift
       GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY")
       ```

5. **Add google-services.json (Android)**
   - Download from Firebase Console
   - Place in `android/app/google-services.json`

6. **Add GoogleService-Info.plist (iOS)**
   - Download from Firebase Console
   - Place in `ios/Runner/GoogleService-Info.plist`

7. **Run the app**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── constants.dart          # App constants and theme colors
├── main.dart               # App entry point
├── routes.dart             # Navigation routes
├── data/
│   └── dummy_data.dart     # Offline fallback data
├── models/                 # Data models
│   ├── auth.dart
│   ├── cart_item.dart
│   ├── item.dart
│   └── ...
├── providers/              # State management
│   ├── item_provider.dart
│   ├── orders_provider.dart
│   └── ...
├── screens/                # UI screens
│   ├── Explore/
│   ├── Shop_items_screen/
│   ├── cart_screen/
│   ├── orders_screen/
│   └── ...
├── services/               # API services
│   └── groceriesResponces.dart
└── widgets/                # Reusable widgets
    └── ...
```

## 🛠️ Dependencies

| Package | Description |
|---------|-------------|
| `provider` | State management |
| `firebase_core` | Firebase initialization |
| `firebase_auth` | Authentication |
| `firebase_database` | Realtime Database |
| `google_maps_flutter` | Maps integration |
| `geolocator` | Location services |
| `flutter_svg` | SVG image support |
| `expandable` | Expandable widgets |
| `image_picker` | Image selection |
| `shared_preferences` | Local storage |

## 🎨 Design

The app features a modern, clean design with:
- **Primary Color**: Green (`#10B981`)
- **Rounded corners** (12-20px radius)
- **Subtle shadows** for depth
- **Gradient buttons** and cards
- **Smooth animations** with bouncing physics
- **Custom Lato font** family

## 🔧 Configuration

### Environment Variables

Create a `.env` file (not committed to git) for sensitive configuration:

```env
API_BASE_URL=https://your-api-url.com
```

### Backend API

The app expects a backend API at the URL configured in `lib/constants.dart`:

```dart
const kBaseURL = 'https://your-api-url.com/api';
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📞 Contact

Your Name - [@Ansam Malkawi](https://www.linkedin.com/in/ansammalkawi/)

Project Link: [https://github.com/yourusername/e_commerce](https://github.com/AnsamMalkawi/e_commerce)

---

⭐ Star this repo if you find it helpful!
