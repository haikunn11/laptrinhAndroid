# 💡 Light Meter - Cảm biến Ánh sáng

Dự án thực hành 3 từ **Chương 20: Cảm biến** theo hướng dẫn trong file `docs/20_sensors.md`.

## 📋 Tính năng

### 🔆 Đo Cường độ Ánh sáng (Lux)
- Hiển thị cường độ ánh sáng thực tế theo đơn vị **Lux**
- Phân loại độ sáng tự động:
  - **TỐI OM (Phòng kín):** < 10 Lux
  - **SÁNG VỪA (Trong nhà):** 10-500 Lux
  - **RẤT SÁNG (Ngoài trời):** > 500 Lux

### 🎨 Giao Diện Thích Ứng
- Màu nền thay đổi tự động theo độ sáng
- Icon bóng đèn thay đổi màu (đen → cam → vàng)
- Theme sáng/tối tự động
- Thanh tiến trình hiển thị cường độ sáng

### 📊 Hình Dung Dữ Liệu
- Thanh progress (0-10000 Lux)
- Biểu tượng chỉ thị độ sáng (Tối/Vừa phải/Sáng)
- Hướng dẫn cách sử dụng realtime

## ⚙️ Yêu Cầu Hệ Thống

- **Thiết bị thật** (điện thoại Android hoặc iOS)
- **Cảm biến ánh sáng** (Photosensor) trên thiết bị
- **Quyền truy cập** cảm biến được cấp

## 🚀 Chạy Dự Án

```bash
# 1. Đi vào thư mục dự án
cd demo_light_sensor

# 2. Cài đặt dependencies
flutter pub get

# 3. Kết nối thiết bị thật và chạy
flutter run
```

## 📸 Hướng dẫn Sử dụng

### Đo Lux Thấp (Tối)
1. **Tắt đèn phòng** hoặc **che camera** (nơi cảm biến ánh sáng)
2. Quan sát giá trị LUX **giảm xuống < 10**
3. Màn hình sẽ chuyển sang **tema tối** tự động
4. **Chụp ảnh màn hình** để minh chứng

### Đo Lux Cao (Sáng)
1. **Bật đèn mạnh** hoặc **đi ra ngoài trời**
2. Để máy dưới **ánh sáng trực tiếp** (mặt trời)
3. Quan sát giá trị LUX **tăng > 500**
4. Màn hình sẽ chuyển sang **tema sáng** tự động
5. **Chụp ảnh màn hình** để minh chứng

### Đo Lux Vừa Phải (Trong nhà)
1. Ở **phòng có ánh sáng bình thường**
2. Quan sát giá trị LUX **50-500 Lux**
3. Giao diện sẽ hiển thị **SÁNG VỪA**

## 🔑 Cấp quyền (Permissions)

Package `light_sensor: ^3.0.1` **không yêu cầu quyền đặc biệt** để hoạt động.

## 📊 Bảng Độ Sáng Tiêu Chuẩn

| Điều Kiện | Lux Range | Trạng Thái |
|-----------|-----------|-----------|
| Sao trời | < 0.005 | Rất tối |
| Phòng kín, đèn tắt | 5-10 | Tối |
| Phòng kín, đèn bật | 50-500 | Vừa phải |
| Ngoài trời, bóng mát | 1000-2000 | Sáng |
| Ngoài trời, mặt trời | 10000-130000 | Rất sáng |

## 🛠️ Công nghệ Sử dụng

- **Flutter:** Framework phát triển ứng dụng
- **light_sensor ^3.0.1:** Plugin cảm biến ánh sáng
- **dart:async:** Quản lý Stream dữ liệu

## 🔍 Nguyên Lý Hoạt động

### Photodiode (Đi-ốt Quang)
- Nằm trên **mặt trước điện thoại** (gần camera)
- Chuyển **photon ánh sáng** thành **dòng điện**
- Dòng càng lớn → Ánh sáng càng mạnh

### Đơn vị Lux (lx)
- **Lux = Lumen/m²** (Độ sáng trên 1 mét vuông)
- Chuẩn quốc tế ISO
- Sử dụng để **điều chỉnh độ sáng màn hình** tự động

## ⚠️ Lưu Ý

1. **Cảm biến ở đâu?** Thường nằm **gần trên cùng điện thoại**, cạnh đèn flash
2. **Che cảm biến:** Không che hoặc dán gì lên cảm biến vì sẽ báo sai
3. **Thực hành thực địa (quan trọng):**
   - Chụp ảnh **tối** (tắt đèn hoặc trong phòng kín)
   - Chụp ảnh **sáng** (dưới ánh mặt trời hoặc đèn mạnh)
   - Chụp thêm ảnh **chứng minh** điều kiện ánh sáng (ví dụ: bóng đèn bật/tắt, mặt trời)

## 📸 Báo Cáo (Yêu Cầu)

Sinh viên cần chuẩn bị:

### Hành động 1 (Trong Tối)
- **Hành động:** Tắt đèn phòng hoặc che cảm biến
- **Chụp ảnh màn hình:** Hiển thị LUX < 10, trạng thái "TỐI OM"
- **Chụp ảnh bằng chứng:** Phòng tối, đèn tắt (hoặc bóng đèn tắt)

### Hành động 2 (Ngoài Sáng)
- **Hành động:** Bật đèn mạnh hoặc ra ngoài trời
- **Chụp ảnh màn hình:** Hiển thị LUX > 500, trạng thái "RẤT SÁNG"
- **Chụp ảnh bằng chứng:** Mặt trời, đèn sáng, hoặc khung cảnh ngoài trời

## 🚨 Nếu Không Hoạt động

### Lỗi 1: Không có dữ liệu Lux
```
→ Kiểm tra: Cảm biến có bị che che không?
→ Thử: Mở ứng dụng Cài đặt > Ứng dụng > demo_light_sensor > Quyền
```

### Lỗi 2: Giá trị Lux lúc cao lúc thấp
```
→ Nguyên nhân: Cảm biến rất nhạy cảm với chuyển động
→ Thử: Giữ điện thoại yên tĩnh vài giây trước khi chụp ảnh
```

### Lỗi 3: Thiết bị không có cảm biến ánh sáng
```
→ Giải pháp: Thay thiết bị khác (máy cũ hoặc rẻ có thể không có cảm biến)
→ Hoặc: Liên hệ giảng viên để được hỗ trợ
```

## 📚 Tài Liệu Tham Khảo

- 📖 [docs/20_sensors.md](../docs/20_sensors.md) - Hướng dẫn đầy đủ
- 🔗 [Light Sensor Package](https://pub.dev/packages/light_sensor)
- 📊 [Tiêu chuẩn Lux (Wikipedia)](https://en.wikipedia.org/wiki/Lux)

---

**Status:** ✅ Sẵn sàng chạy  
**Flutter Analyze:** ✅ No issues found!  
**Date:** 2025-12-28

