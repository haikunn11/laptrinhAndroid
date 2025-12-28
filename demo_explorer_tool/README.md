# 🧭 Explorer Tool - GPS & La Bàn Điện Tử

Dự án thực hành 2 từ **Chương 20: Cảm biến** theo hướng dẫn trong file `docs/20_sensors.md`.

## 📋 Tính năng

### 1. **GPS (Vị trí địa lý)**
- Đọc tọa độ Vĩ độ (Latitude) và Kinh độ (Longitude)
- Hiển thị độ cao (Altitude) so với mặt nước biển
- Hiển thị độ chính xác (Accuracy) của tín hiệu GPS
- Nút "Cập nhật vị trí" để làm mới dữ liệu

### 2. **La Bàn (Magnetometer)**
- Hiển thị hướng theo độ (0-360°)
- Kim chỉ bắc xoay theo hướng thực tế
- Hiển thị hướng chính (N, NE, E, SE, S, SW, W, NW)
- Hiển thị giá trị cảm biến từ trường (X, Y, Z) để debug

## ⚙️ Yêu cầu Hệ thống

- **Thiết bị thật** (điện thoại Android hoặc iOS)
- **GPS phải được bật** trên điện thoại
- **Ở ngoài trời** để GPS hoạt động tốt (trong nhà không có tín hiệu GPS)
- **La bàn hoạt động** cả trong nhà lẫn ngoài trời (dựa vào từ trường Trái đất)

## 🚀 Chạy Dự Án

```bash
# 1. Đi vào thư mục dự án
cd demo_explorer_tool

# 2. Cài đặt dependencies
flutter pub get

# 3. Kết nối thiết bị thật và chạy
flutter run
```

## 📍 Hướng dẫn Sử dụng

### GPS
1. **Bật Location Service** trên điện thoại
2. Cho phép quyền truy cập GPS khi hỏi
3. Đi ra **ngoài trời** (sân trường, công viên, v.v.)
4. Ứng dụng sẽ hiển thị:
   - Vĩ độ (Latitude)
   - Kinh độ (Longitude)
   - Độ cao (Altitude)
   - Độ chính xác (Accuracy)
5. Nhấn nút "Cập nhật vị trí" để làm mới

### La Bàn
1. Ứng dụng sẽ **tự động hoạt động** (không cần bật gì thêm)
2. Giữ điện thoại **phẳng** để la bàn chính xác
3. Kim đỏ sẽ chỉ **hướng Bắc** (Trái đất)
4. Xoay điện thoại, kim sẽ xoay theo

## 🔑 Cấp quyền (Permissions)

File `AndroidManifest.xml` đã cấu hình:

```xml
<!-- Quyền vị trí chính xác (dùng GPS) -->
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<!-- Quyền vị trí tương đối (dùng Wifi/Cell tower) -->
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

## 📸 Yêu cầu Báo Cáo (Theo File Docs)

Sinh viên cần nộp báo cáo gồm:

1. **Ảnh chụp màn hình GPS:**
   - Hiển thị rõ Vĩ độ, Kinh độ, Độ cao
   - Độ chính xác ±XXm

2. **Ảnh check-in ngoài trời:**
   - Chứng minh bạn đang ở **ngoài trời** thực tế
   - (Công viên, sân trường, trước cửa nhà, v.v.)

3. **Ảnh chụp màn hình La Bàn:**
   - Hiển thị hướng (N, S, E, W, ...)
   - Kim chỉ bắc xoay đúng

## 🛠️ Công nghệ Sử dụng

- **Flutter:** Framework phát triển ứng dụng
- **sensors_plus:** Plugin cảm biến (Magnetometer)
- **geolocator:** Plugin GPS (Vị trí địa lý)
- **dart:math:** Tính toán góc (atan2, pi)

## 🔍 Nguyên lý Hoạt động

### GPS (Global Positioning System)
- Sử dụng **ít nhất 4 vệ tinh** để tính toán vị trí
- Phương pháp: **Phép đạc tam giác** (Trilateration)
- Cần **ngoài trời rõ ràng** để nhận tín hiệu vệ tinh
- Độ chính xác: ±5-10 mét trong điều kiện tốt

### La Bàn (Magnetometer)
- Sử dụng **Hiệu ứng Hall** để phát hiện từ trường
- Đọc từ trường **cực Bắc của Trái đất**
- Công thức: `angle = atan2(Y, X)` (Radian → Độ)
- Nhạy cảm với kim loại gần đó (ốp lưng sắt có thể gây nhiễu)

## ⚠️ Lưu Ý

1. **GPS chậm ở lần đầu:** GPS cần 30-60 giây để "warm-up" và tìm vệ tinh lần đầu tiên
2. **La bàn chậm:** Nếu bạn vừa di chuyển nhanh, la bàn cần vài giây để ổn định
3. **Nhiễu cảm biến:** Không cầm điện thoại quá sát kim loại (nhẫn, đồng hồ, v.v.)
4. **Trong nhà không có GPS:** Chỉ có thể dùng La bàn trong nhà

## 📚 Tài Liệu Tham Khảo

- [Tài liệu Geolocator](https://pub.dev/packages/geolocator)
- [Tài liệu Sensors Plus](https://pub.dev/packages/sensors_plus)
- [Chương 20 trong docs/20_sensors.md](../docs/20_sensors.md)

---

**Tác giả:** Sinh viên TLU  
**Ngày tạo:** 2025  
**Cập nhật:** Theo yêu cầu thực hành

