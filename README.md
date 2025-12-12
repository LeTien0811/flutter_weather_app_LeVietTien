# Weather App - Ứng dụng Dự báo Thời tiết

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![OpenWeatherMap](https://img.shields.io/badge/OpenWeatherMap-orange?style=for-the-badge)

Ứng dụng thời tiết đa nền tảng được xây dựng bằng Flutter, tích hợp API OpenWeatherMap để cung cấp thông tin thời tiết thời gian thực.

[Tính năng](#-tính-năng) • [Cài đặt](#-cài-đặt) • [Screenshots](#-screenshots) • [Công nghệ](#-công-nghệ-sử-dụng)

</div>

---

## 📱 Giới thiệu

Weather App là ứng dụng dự báo thời tiết hiện đại, cung cấp thông tin thời tiết chính xác và cập nhật cho bất kỳ địa điểm nào trên thế giới. Ứng dụng hỗ trợ định vị tự động, tìm kiếm thành phố, và hoạt động offline với dữ liệu được cache.

## ✨ Tính năng

### Tính năng chính

- ☀️ **Thời tiết hiện tại**
    - Nhiệt độ thực tế và cảm nhận
    - Biểu tượng thời tiết động
    - Mô tả chi tiết điều kiện thời tiết
    - Thông tin thành phố và quốc gia

- 📊 **Chi tiết thời tiết**
    - Độ ẩm không khí
    - Tốc độ và hướng gió
    - Áp suất khí quyển
    - Tầm nhìn xa
    - Độ che phủ của mây
    - Thời gian mặt trời mọc/lặn

- 📅 **Dự báo thời tiết**
    - Dự báo theo giờ (24 giờ tới)
    - Dự báo theo ngày (5-7 ngày)
    - Nhiệt độ cao nhất/thấp nhất

- 🔍 **Tìm kiếm thành phố**
    - Tìm kiếm theo tên thành phố
    - Lưu lịch sử tìm kiếm
    - Quản lý thành phố yêu thích (tối đa 5)
    - Gợi ý tìm kiếm thông minh

- 📍 **Dịch vụ định vị**
    - Tự động phát hiện vị trí hiện tại
    - Yêu cầu quyền truy cập vị trí
    - Chọn vị trí thủ công
    - Hiển thị tên thành phố từ tọa độ

- 📶 **Hỗ trợ Offline**
    - Cache dữ liệu thời tiết gần nhất
    - Hoạt động khi mất kết nối
    - Hiển thị thời gian cập nhật cuối
    - Đồng bộ tự động khi có mạng

- ⚙️ **Cài đặt tùy chỉnh**
    - Chuyển đổi đơn vị nhiệt độ (°C/°F)
    - Đơn vị tốc độ gió (km/h, m/s, mph)
    - Định dạng giờ 12/24h
    - Chế độ sáng/tối

### Tính năng nâng cao (Bonus)

- 🔄 **Pull-to-refresh**
    - Làm mới dữ liệu bằng cách kéo xuống
    - Hiệu ứng loading đẹp mắt

- 🎯 **Xử lý lỗi thông minh**
    - Thông báo lỗi rõ ràng
    - Gợi ý khắc phục
    - Retry tự động

## 🚀 Cài đặt

### Yêu cầu hệ thống

- Flutter SDK: >= 3.0.0
- Dart SDK: >= 3.0.0
- Android Studio / VS Code
- Thiết bị Android (API 21+) hoặc iOS (12.0+)

### Bước 1: Clone repository

```bash
git clone https://github.com/LeTien0811/flutter_weather_app_LeVietTien.git
cd flutter_weather_app
```

### Bước 2: Cài đặt dependencies

```bash
flutter pub get
```

### Bước 3: Cấu hình API Key

1. **Đăng ký tài khoản OpenWeatherMap**
    - Truy cập: https://openweathermap.org/api
    - Đăng ký tài khoản miễn phí
    - Lấy API key từ dashboard

2. **Tạo file `.env`**
   ```bash
   cp .env.example .env
   ```

3. **Thêm API key vào file `.env`**
   ```env
   OPENWEATHER_API_KEY=your_actual_api_key_here
   ```

   ⚠️ **LƯU Ý:** Không bao giờ commit file `.env` lên GitHub!

### Bước 4: Cấu hình quyền

#### Android (`android/app/src/main/AndroidManifest.xml`)

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

#### iOS (`ios/Runner/Info.plist`)

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Ứng dụng cần truy cập vị trí để hiển thị thời tiết tại vị trí của bạn</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>Ứng dụng cần truy cập vị trí để cập nhật thời tiết</string>
```

### Bước 5: Chạy ứng dụng

```bash
# Chạy trên emulator/simulator
flutter run

# Chạy trên thiết bị thật
flutter run -d <device_id>

# Build APK (Android)
flutter build apk --release

# Build IPA (iOS)
flutter build ios --release
```

## 📸 Hình Ảnh Và Video Demo Ứng Dụng (Screenshots)
 **Nội Dung Video**
 - Show ứng dụng ở các trạng thái, kết quả của các unit test, bảo mật .env...
[![Xem video demo](<img src="assets/ScreenShot/giaodienthoitiet1.png" width="400"/>)](https://drive.google.com/file/d/1C_vwoin-2ZMo931bWw2jk62Jbk6loky4/view?usp=sharing)

### Màn hình chính

<div align="center">
  <img src="assets/ScreenShot/giaodienthoitiet1.png" width="250" alt="Mây Thưa"/>
  <img src="assets/ScreenShot/giaodienthoitiet2.png" width="250" alt="Mây Đen U "/>
  <img src="assets/ScreenShot/giaodienthoitiet3.png" width="250" alt="Mây Rải Rác"/>
</div>

### Các tính năng

<div align="center">
  <img src="assets/ScreenShot/giaodientimkiem.png" width="250" alt="Tìm kiếm"/>
  <img src="assets/ScreenShot/giaodiendubao.png" width="250" alt="Dự báo"/>
  <img src="assets/ScreenShot/giaodiencaidat.png" width="250" alt="Cài đặt"/>
</div>

### Trạng thái đặc biệt

<div align="center">
  <img src="assets/ScreenShot/GiaoDienDangTai.png" width="250" alt="Đang tải"/>
  <img src="assets/ScreenShot/giaodienthongbaoloi.png" width="250" alt="Lỗi"/>
  <img src="assets/ScreenShot/giaodienchedooffline.png" width="250" alt="Chế độ offline"/>
</div>

## 🛠️ Công nghệ sử dụng

### Framework & Language
- **Flutter** - UI framework đa nền tảng
- **Dart** - Ngôn ngữ lập trình

### Packages chính

| Package | Version | Mục đích |
|---------|---------|----------|
| `http` | ^1.1.0 | HTTP requests |
| `provider` | ^6.1.1 | State management |
| `geolocator` | ^10.1.0 | Location services |
| `geocoding` | ^2.1.1 | Reverse geocoding |
| `shared_preferences` | ^2.2.2 | Local storage |
| `intl` | ^0.18.1 | Date formatting |
| `cached_network_image` | ^3.3.0 | Image caching |
| `flutter_dotenv` | ^5.1.0 | Environment variables |
| `connectivity_plus` | ^5.0.2 | Network connectivity |

### API
- **OpenWeatherMap API** - Dữ liệu thời tiết
    - Current Weather API
    - 5 Day Forecast API
    - Weather Icons

## 📁 Cấu trúc dự án

```
lib/
├── main.dart                      # Entry point
├── models/                        # Data models
│   ├── weather_model.dart
│   ├── forecast_model.dart
│   ├── setting_model.dart
│   └── location_model.dart
├── services/                      # Business logic
│   ├── weather_service.dart       # API calls
│   ├── location_service.dart      # GPS & geocoding
│   └── storage_service.dart       # Cache management
├── providers/                     # State management
│   └── weather_provider.dart
├── screens/                       # UI screens
│   ├── home_screen.dart
│   ├── search_screen.dart
│   └── settings_screen.dart
├── widgets/                       # Reusable widgets
│   ├── current_weather_card.dart
│   ├── hourly_forecast_list.dart
│   ├── daily_forecast_card.dart
│   ├── weather_detail_item.dart
│   ├── loading_shimmer.dart
│   ├── mini_card_hourly_forecast.dart
│   ├── app_bar.dart
│   └── error_widget.dart
├── utils/                         # Utilities
│   └── constants.dart
└── config/                        # Configuration
    └── api_config.dart
```

### Kịch bản test thủ công

#### 1. Điều kiện mạng
- ✅ Kết nối ổn định
- ✅ Kết nối chậm
- ✅ Mất kết nối (offline)
- ✅ Khôi phục kết nối

#### 2. Quyền định vị
- ✅ Cho phép quyền
- ✅ Từ chối quyền
- ✅ Từ chối vĩnh viễn

#### 3. Tìm kiếm
- ✅ Thành phố hợp lệ
- ✅ Thành phố không tồn tại
- ✅ Tìm kiếm rỗng
- ✅ Ký tự đặc biệt

#### 4. API
- ✅ Response thành công
- ✅ Rate limit exceeded
- ✅ Invalid API key
- ✅ Timeout

## 🔒 Bảo mật

### API Key Protection

- ✅ API key được lưu trong file `.env`
- ✅ File `.env` được thêm vào `.gitignore`
- ✅ Cung cấp `.env.example` để hướng dẫn
- ✅ Không hardcode API key trong source code
- ✅ Sử dụng `flutter_dotenv` để load environment variables

### Best Practices

```dart
// ❌ KHÔNG làm thế này
const apiKey = 'your_api_key_123456';

// ✅ Làm thế này
final apiKey = dotenv.env['OPENWEATHER_API_KEY'];
```

## 🐛 Known Issues & Limitations

### Hiện tại
- Giới hạn 1,000 API calls/ngày (free tier)
- Dự báo chỉ có 5 ngày (free tier)
- Không có weather alerts trong free tier
- Cache chỉ lưu 30 phút

### Đang phát triển
- [ ] Weather maps integration
- [ ] Air quality index
- [ ] Weather notifications
- [ ] Multi-language support

## 🚧 Future Improvements

### Ngắn hạn
- [ ] Thêm hoạt ảnh thời tiết
- [ ] Tối ưu performance
- [ ] Cải thiện UI/UX
- [ ] Thêm unit tests

### Dài hạn
- [ ] Tích hợp nhiều API (fallback)
- [ ] Machine learning cho dự báo
- [ ] Social features (chia sẻ thời tiết)
- [ ] Premium features
- [ ] Web version

## 📝 Changelog

### Version 1.0.0 (12/12/2025)
- ✨ Initial release
- ✅ Current weather display
- ✅ 5-day forecast
- ✅ Location services
- ✅ Search functionality
- ✅ Offline support
- ✅ Settings screen

## 👨‍💻 Tác giả

**Lê Việt Tiến**
- MSSV: 2224801030398
- Email: letien2081@gmail.com
- GitHub: [LeTien0811](https://github.com/LeTien0811)

## 📄 License

Dự án này được phát triển cho mục đích học tập tại Đại học Thủ Dầu Một.
Copyright (c) 2025 LeVietTien

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software.
```

## 🙏 Acknowledgments

- [OpenWeatherMap](https://openweathermap.org/) - Weather data API
- [Flutter](https://flutter.dev/) - UI framework
- [Thu Dau Mot University](https

```
