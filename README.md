# 👞 CobblerConnect

<div align="center">
  <h3>A Premium Marketplace Connecting Customers with Master Cobblers</h3>
  <p>Where Traditional Craftsmanship Meets Modern Convenience</p>
</div>

---

## 📱 **About the App**

CobblerConnect is a comprehensive Flutter application that connects customers needing shoe repairs with professional cobblers. The platform features dedicated dashboards for both customers and cobblers, providing a seamless repair experience.

### 🎯 **Problem Solved**
- ❌ Hard to find reliable cobblers nearby
- ❌ No transparent pricing for shoe repairs
- ❌ Difficulty tracking repair status
- ❌ Limited communication between customers and cobblers

### 💡 **Solution**
- ✅ One-tap booking for shoe repairs
- ✅ Real-time order tracking
- ✅ In-app chat between customers and cobblers
- ✅ Secure payment gateway (planned)
- ✅ Rating and review system

---

## ✨ **Features**

### 🛒 **Customer Features**

| Feature | Description |
|---------|-------------|
| 🔍 **Browse Cobblers** | Find cobblers near you with ratings and reviews |
| 📍 **Map View** | See cobblers locations on interactive map |
| 📅 **Book Services** | Schedule pickups and repairs with date/time selection |
| 💬 **Live Chat** | Direct communication with assigned cobblers |
| 📦 **Order Tracking** | Real-time status updates (Pickup → Workshop → QC → Delivery) |
| ⭐ **Reviews** | Rate and review services after completion |
| 👤 **Profile** | Manage addresses, payment methods, and preferences |
| 🔔 **Notifications** | Get alerts for order updates and promotions |

### 🔧 **Cobbler Features**

| Feature | Description |
|---------|-------------|
| 💰 **Earnings Dashboard** | Track daily/weekly/monthly earnings |
| 📋 **Request Management** | Accept or decline incoming repair requests |
| 🔨 **Job Tracking** | Manage active repairs with progress indicators |
| 💬 **Customer Chat** | Communicate with customers directly |
| 📊 **Analytics** | View performance metrics and insights |
| ⚙️ **Shop Profile** | Manage services, pricing, and working hours |
| 🏆 **Verification Badge** | Get verified as a trusted artisan |

---

## 🛠️ **Tech Stack**

| Technology | Version | Purpose |
|------------|---------|---------|
| Flutter | 3.0+ | Cross-platform UI framework |
| Dart | 3.0+ | Programming language |
| Provider | 6.1.1 | State management |
| Google Fonts | 6.1.0 | Typography |
| Cached Network Image | 3.3.0 | Image caching |
| Flutter Animate | 4.5.0 | Animations |
| Shimmer | 3.0.0 | Loading effects |

---

## 📁 **Project Structure**
cobbler_connect/
├── lib/
│ ├── main.dart
│ ├── core/
│ │ ├── theme/
│ │ │ ├── app_colors.dart
│ │ │ └── app_typography.dart
│ │ ├── security/
│ │ ├── services/
│ │ ├── providers/
│ │ └── validators/
│ └── presentation/
│ ├── auth/
│ ├── home/
│ ├── cobbler/
│ ├── payment/
│ └── splash/
├── android/
├── ios/
├── web/
├── linux/
├── windows/
├── macos/
└── pubspec.yaml


---

## 🎨 **Design System**

### Color Palette

| Color Name | Hex Code | Usage |
|------------|----------|-------|
| Primary Brown | `#502916` | Headers, primary buttons |
| Primary Light | `#6B3F2A` | Gradients, containers |
| Secondary Amber | `#FDBA49` | Accents, CTAs |
| Surface Cream | `#FBF9F6` | Background |
| On Surface | `#1B1C1A` | Primary text |
| Success Green | `#10B981` | Completed status |
| Error Red | `#BA1A1A` | Errors |
| Warning Orange | `#F59E0B` | In-progress |

### Typography

| Type | Font | Size | Usage |
|------|------|------|-------|
| Headline | Montserrat | 32px | Screen titles |
| Title | Montserrat | 18px | Card titles |
| Body | Plus Jakarta Sans | 14px | General text |
| Label | Plus Jakarta Sans | 12px | UI labels |

### Spacing
- **Base:** 8px grid system
- **Padding:** 16px standard, 20px edges
- **Gaps:** 8px, 12px, 16px, 24px

---

## 🚀 **Quick Start**

```bash
# Clone the repository
git clone https://github.com/ashmal1111/cobbler_connect.git

# Navigate to project
cd cobbler_connect

# Get dependencies
flutter pub get

# Run the app
flutter run -d chrome

# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release

# Linux
flutter build linux --release
🔒 Security Features

    ✅ Input validation for all forms

    ✅ Password strength enforcement (8+ chars, uppercase, lowercase, numbers, special chars)

    ✅ Email validation with regex

    ✅ Phone number validation (10-digit)

    ✅ Card number validation (Luhn algorithm)

    ✅ Rate limiting for login attempts

    ✅ Secure storage for tokens

    ✅ XSS prevention with input sanitization

    ✅ SQL injection prevention

📱 Platform Support
Platform	Status
Android	✅
iOS	✅
Web	✅
Linux	✅
Windows	✅
macOS	✅
📊 Project Statistics
Metric	Value
Total Files	144+
Dart Files	35+
Lines of Code	8,795+
Screens	8+
Custom Widgets	20+
📸 Screenshots
Customer Flow

    Login / Signup Screen

    Home Screen with Categories

    Browse Cobblers

    Book Service

    Order Tracking

    Chat with Cobbler

    Profile Management

Cobbler Flow

    Earnings Dashboard

    Request Management

    Active Jobs

    Customer Chat

    Shop Profile

    Analytics

🤝 Contributing

    Fork the repository

    Create feature branch (git checkout -b feature/amazing-feature)

    Commit changes (git commit -m 'Add amazing feature')

    Push to branch (git push origin feature/amazing-feature)

    Open a Pull Request

📄 License

MIT License - See LICENSE file for details
👤 Developer

Mohammed Ashmal PK

    GitHub: @ashmal1111

    Email: ashmal@cobblerconnect.com

🙏 Acknowledgments

    Flutter team for the amazing framework

    Material Design for design guidelines

    Open source community for packages

📞 Contact

    GitHub: https://github.com/ashmal1111/cobbler_connect

    Website: https://cobblerconnect.com (coming soon)
<div align="center"> <p>Made with ❤️ for shoe lovers</p> <p>© 2024 CobblerConnect. All rights reserved.</p> <p>⭐ Star this repo if you like it!</p> </div> ```
