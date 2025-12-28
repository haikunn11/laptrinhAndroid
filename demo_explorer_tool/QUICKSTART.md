# 🧭 HƯỚNG DẪN NHANH - Explorer Tool

## 📦 Dự Án Đã Tạo
✅ **demo_explorer_tool** - Bài thực hành 2 từ Chương 20: Cảm biến

## 📁 Cấu Trúc Chính
```
demo_explorer_tool/
├── lib/
│   ├── main.dart                 (Entry point)
│   └── explorer_tool.dart        (Widget chính: GPS + La Bàn)
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml   (Cấp quyền GPS)
├── pubspec.yaml                  (Dependencies: geolocator, sensors_plus)
└── README.md                      (Hướng dẫn chi tiết)
```

## ⚡ Chạy Nhanh
```bash
cd demo_explorer_tool
flutter pub get
flutter run  # Phải chạy trên thiết bị thật
```

## 🎯 Tính Năng Chính

### 📍 GPS (Vị trí địa lý)
- Hiển thị Vĩ độ (Latitude)
- Hiển thị Kinh độ (Longitude)
- Hiển thị Độ cao (Altitude)
- Hiển thị Độ chính xác (Accuracy)
- Nút "Cập nhật vị trí" để làm mới

### 🧭 La Bàn (Magnetometer)
- Hiển thị góc hướng (0-360°)
- Kim chỉ bắc (đỏ) xoay theo hướng thực tế
- Hiển thị hướng chính (N, NE, E, SE, S, SW, W, NW)
- Giá trị cảm biến từ trường (X, Y, Z) để debug

## ✅ Kiểm Tra Code
```bash
cd demo_explorer_tool
flutter analyze    # ✅ No issues found!
```

## 🔑 Quyền Được Cấu Hình
- ✅ `ACCESS_FINE_LOCATION` (GPS chính xác)
- ✅ `ACCESS_COARSE_LOCATION` (Wifi/Cell tower)

## 📸 Báo Cáo (Yêu Cầu)
Sinh viên cần chuẩn bị:
1. **Ảnh màn hình GPS** + **Ảnh check-in ngoài trời**
2. **Ảnh màn hình La Bàn** hiển thị hướng chính xác

## ⚠️ Lưu Ý Quan Trọng
- 🚨 **PHẢI CHẠY TRÊN THIẾT BỊ THẬT** (không phải emulator)
- 🚨 **GPS chỉ hoạt động NGOÀI TRỜI** (bật Location Service)
- 🚨 **La bàn hoạt động ở bất kỳ đâu** (nhưng không quá gần kim loại)
- 🚨 **GPS warm-up lần đầu:** Chờ 30-60 giây để tìm vệ tinh

## 🛠️ Dependencies
- `sensors_plus: ^6.1.0` → Magnetometer (La bàn)
- `geolocator: ^13.0.0` → GPS (Vị trí)
- `permission_handler: ^11.3.1` → Quản lý quyền

## 📚 Tài Liệu
- 📖 [docs/20_sensors.md](../docs/20_sensors.md) - Hướng dẫn đầy đủ
- 📖 [README.md](README.md) - Hướng dẫn chi tiết trong dự án
- 🔗 [Geolocator Package](https://pub.dev/packages/geolocator)
- 🔗 [Sensors Plus Package](https://pub.dev/packages/sensors_plus)

---
**Status:** ✅ Sẵn sàng chạy  
**Flutter Analyze:** ✅ No issues found!  
**Date:** 2025-12-28

