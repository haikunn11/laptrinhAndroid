# ⚡ HƯỚNG DẪN NHANH - Light Meter

## 📦 Dự Án Đã Tạo
✅ **demo_light_sensor** - Bài thực hành 3 từ Chương 20: Cảm biến

## 📁 Cấu Trúc Chính
```
demo_light_sensor/
├── lib/
│   ├── main.dart              (Entry point)
│   └── light_meter.dart       (Widget chính: Đo cường độ ánh sáng)
├── pubspec.yaml               (Dependencies: light_sensor ^3.0.1)
└── README.md                  (Hướng dẫn chi tiết)
```

## ⚡ Chạy Nhanh
```bash
cd demo_light_sensor
flutter pub get
flutter run  # Phải chạy trên thiết bị thật
```

## 🎯 Tính Năng Chính

### 💡 Đo Lux (Cường độ Ánh sáng)
- **Hiển thị:** Giá trị Lux (lumen/m²)
- **Phân loại tự động:**
  - TỐI OM: < 10 Lux
  - SÁNG VỪA: 10-500 Lux
  - RẤT SÁNG: > 500 Lux

### 🎨 Giao Diện Thích Ứng
- Màu nền thay đổi theo độ sáng
- Icon bóng đèn đổi màu (đen → cam → vàng)
- Theme sáng/tối tự động
- Thanh progress + biểu tượng chỉ thị

## ✅ Kiểm Tra Code
```bash
cd demo_light_sensor
flutter analyze    # ✅ No issues found!
```

## 📸 Báo Cáo (Yêu Cầu)

### Hành động 1: Đo độ TỐI
1. Tắt đèn hoặc che cảm biến
2. Chụp ảnh màn hình khi LUX < 10
3. Chụp ảnh bằng chứng (tối, đèn tắt)

### Hành động 2: Đo độ SÁNG
1. Bật đèn mạnh hoặc ra ngoài trời
2. Chụp ảnh màn hình khi LUX > 500
3. Chụp ảnh bằng chứng (mặt trời, đèn sáng)

## ⚙️ Dependencies
- `light_sensor: ^3.0.1` → Cảm biến ánh sáng

## 🛠️ Công nghệ
- **Flutter** → Framework
- **light_sensor** → Plugin cảm biến
- **dart:async** → Quản lý Stream

## ⚠️ Lưu Ý Quan Trọng
- 🚨 **PHẢI CHẠY TRÊN THIẾT BỊ THẬT** (không phải emulator)
- 🚨 **Cảm biến ánh sáng ở:** Gần trên cùng điện thoại (cạnh đèn flash)
- 🚨 **Không che cảm biến** bằng giấy, dán, v.v.
- 🚨 **Giữ điện thoại yên tĩnh** khi đo để có kết quả chính xác

## 📚 Tài Liệu
- 📖 [docs/20_sensors.md](../docs/20_sensors.md) - Hướng dẫn đầy đủ
- 📖 [README.md](README.md) - Hướng dẫn chi tiết trong dự án
- 🔗 [Light Sensor Package](https://pub.dev/packages/light_sensor)

---
**Status:** ✅ Sẵn sàng chạy  
**Flutter Analyze:** ✅ No issues found!  
**Date:** 2025-12-28

