# 📱 Flutter Sensors Projects - TLU

Bộ 3 dự án thực hành **Cảm biến (Sensors)** từ Chương 20 của giáo trình **Flutter - TLU Ebook**.

## 📋 Danh Sách Dự Án

### 1️⃣ Motion Tracker - Đếm Lắc/Nhảy
**📁 Thư mục:** `demo_motion_tracker/`

- **Cảm biến:** Accelerometer (Gia tốc kế)
- **Tính năng:**
  - Đếm số lần lắc/nhảy bằng cách phát hiện gia tốc > 15 m/s²
  - Hiển thị giá trị gia tốc thực tế (m/s²)
  - Màu nền thay đổi ngẫu nhiên sau mỗi lần lắc
  - Debounce 500ms để tránh đếm lặp lại

**Chạy:**
```bash
cd demo_motion_tracker
flutter pub get
flutter run
```

---

### 2️⃣ Explorer Tool - GPS + La Bàn
**📁 Thư mục:** `demo_explorer_tool/`

- **Cảm biến:** GPS (Vị trí) + Magnetometer (La bàn)
- **Tính năng:**
  - Hiển thị Vĩ độ (Latitude), Kinh độ (Longitude), Độ cao (Altitude)
  - Hiển thị độ chính xác GPS (Accuracy)
  - La bàn xoay hiển thị hướng bắc chính xác
  - Hiển thị hướng chính (N, NE, E, SE, S, SW, W, NW)
  - Nút "Cập nhật vị trí" để làm mới dữ liệu GPS

**Chạy:**
```bash
cd demo_explorer_tool
flutter pub get
flutter run
```

**Lưu ý:** GPS chỉ hoạt động **ngoài trời**, cần bật Location Service

---

### 3️⃣ Light Meter - Đo Ánh Sáng
**📁 Thư mục:** `demo_light_sensor/`

- **Cảm biến:** Light Sensor (Cảm biến Ánh sáng)
- **Tính năng:**
  - Đo cường độ ánh sáng theo đơn vị **Lux**
  - Phân loại độ sáng tự động (Tối/Vừa phải/Sáng)
  - Giao diện thích ứng (tema sáng/tối theo ánh sáng)
  - Thanh tiến trình hiển thị cường độ sáng (0-10000 Lux)
  - Icon bóng đèn đổi màu theo độ sáng

**Chạy:**
```bash
cd demo_light_sensor
flutter pub get
flutter run
```

---

## 🛠️ Yêu Cầu Hệ Thống

- **Flutter SDK** >= 3.10.0
- **Dart** >= 3.0.0
- **Android Studio** hoặc **VS Code**
- **Thiết bị thật** (Android hoặc iOS) - **Không chạy được trên Emulator**

## 📦 Cài Đặt Toàn Bộ

1. **Clone repository:**
```bash
git clone https://github.com/<username>/tlu-sensors-flutter.git
cd tlu-sensors-flutter
```

2. **Cài đặt dependencies cho từng dự án:**
```bash
cd demo_motion_tracker && flutter pub get
cd ../demo_explorer_tool && flutter pub get
cd ../demo_light_sensor && flutter pub get
```

3. **Chạy từng dự án:**
```bash
# Motion Tracker
cd demo_motion_tracker
flutter run

# Explorer Tool
cd demo_explorer_tool
flutter run

# Light Meter
cd demo_light_sensor
flutter run
```

## 📚 Cấu Trúc Thư Mục

```
tlu-sensors-flutter/
├── demo_motion_tracker/        # Bài 1: Accelerometer
│   ├── lib/
│   │   ├── main.dart
│   │   └── motion_tracker.dart
│   ├── pubspec.yaml
│   ├── README.md
│   └── ...
│
├── demo_explorer_tool/         # Bài 2: GPS + Magnetometer
│   ├── lib/
│   │   ├── main.dart
│   │   └── explorer_tool.dart
│   ├── android/
│   │   └── app/src/main/AndroidManifest.xml
│   ├── pubspec.yaml
│   ├── README.md
│   └── ...
│
├── demo_light_sensor/          # Bài 3: Light Sensor
│   ├── lib/
│   │   ├── main.dart
│   │   └── light_meter.dart
│   ├── pubspec.yaml
│   ├── README.md
│   └── ...
│
├── README.md                   # File này
├── .gitignore
└── COMPARISON_SENSORS.md       # So sánh chi tiết 3 dự án
```

## 🔑 Dependencies

### Motion Tracker
```yaml
sensors_plus: ^6.1.0
```

### Explorer Tool
```yaml
sensors_plus: ^6.1.0
geolocator: ^13.0.0
permission_handler: ^11.3.1
```

### Light Meter
```yaml
light_sensor: ^3.0.1
```

## 📸 Yêu Cầu Báo Cáo

### Bài 1: Motion Tracker
- [ ] Ảnh màn hình: SHAKE COUNT > 10
- [ ] Ảnh minh chứng: Cầm máy lắc/nhảy

### Bài 2: Explorer Tool
- [ ] Ảnh màn hình GPS (Lat/Long/Alt)
- [ ] Ảnh check-in ngoài trời
- [ ] Ảnh màn hình La Bàn (hướng chính xác)

### Bài 3: Light Meter
- [ ] Ảnh màn hình: LUX < 10 (tối)
- [ ] Ảnh bằng chứng: Phòng tối/đèn tắt
- [ ] Ảnh màn hình: LUX > 500 (sáng)
- [ ] Ảnh bằng chứng: Mặt trời/đèn sáng

## ⚠️ Lưu Ý Quan Trọng

1. **Phải chạy trên thiết bị thật** - Emulator không hỗ trợ cảm biến
2. **GPS (Explorer Tool):**
   - Bật Location Service trên điện thoại
   - Phải ở **ngoài trời** để nhận tín hiệu GPS
   - Lần đầu cần 30-60 giây để tìm vệ tinh
3. **La Bàn (Explorer Tool):**
   - Giữ điện thoại phẳng
   - Tránh gần kim loại hoặc nam châm
4. **Light Sensor:**
   - Cảm biến nằm gần trên cùng điện thoại (cạnh flash)
   - Không che cảm biến
   - Kết quả nhạy cảm - giữ yên tĩnh khi đo

## 🔄 Cập Nhật Code

Để cập nhật code trên GitHub sau khi chỉnh sửa:

```bash
git add .
git commit -m "Update: Mô tả thay đổi"
git push origin main
```

## 📖 Tài Liệu Tham Khảo

- [Flutter Official Documentation](https://flutter.dev/docs)
- [sensors_plus Package](https://pub.dev/packages/sensors_plus)
- [geolocator Package](https://pub.dev/packages/geolocator)
- [light_sensor Package](https://pub.dev/packages/light_sensor)

## 👨‍💼 Tác Giả

- **Sinh viên:** [Tên của bạn]
- **Lớp:** [Tên lớp]
- **Trường:** Đại Học Thủy Lợi (TLU)

## 📝 Giấy Phép

Các dự án này được tạo cho mục đích **học tập và chấm điểm**.

---

**Ngày tạo:** 2025-12-28  
**Chương:** 20 - Cảm Biến (Sensors)  
**Trạng thái:** ✅ Sẵn sàng chấm điểm

