import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:geolocator/geolocator.dart';

class ExplorerTool extends StatefulWidget {
  const ExplorerTool({super.key});

  @override
  State<ExplorerTool> createState() => _ExplorerToolState();
}

class _ExplorerToolState extends State<ExplorerTool> {
  String _locationMessage = "Đang lấy vị trí...";

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  // Hàm xin quyền và lấy vị trí
  Future<void> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 1. Kiểm tra GPS Hardware có bật không
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _locationMessage = "Hãy bật GPS (Location Service)!");
      return;
    }

    // 2. Kiểm tra quyền của Ứng dụng
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => _locationMessage = "Quyền vị trí bị từ chối.");
        return;
      }
    }

    // 3. Lấy tọa độ hiện tại (High Accuracy dùng GPS)
    try {
      Position position = await Geolocator.getCurrentPosition();
      setState(() {
        _locationMessage =
            "Vĩ độ (Lat): ${position.latitude.toStringAsFixed(6)}\nKinh độ (Long): ${position.longitude.toStringAsFixed(6)}\nĐộ cao (Alt): ${position.altitude.toStringAsFixed(1)}m\nĐộ chính xác: ±${position.accuracy.toStringAsFixed(1)}m";
      });
    } catch (e) {
      setState(() => _locationMessage = "Lỗi lấy GPS: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Explorer Tool - GPS + La Bàn"),
        backgroundColor: Colors.grey[900],
      ),
      body: Column(
        children: [
          // Phần 1: Hiển thị GPS
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.blueGrey[900],
            child: Column(
              children: [
                const Text(
                  "📍 VỊ TRÍ GPS HIỆN TẠI",
                  style: TextStyle(
                      color: Colors.cyan, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  _locationMessage,
                  style: const TextStyle(
                      color: Colors.greenAccent, fontSize: 14, fontFamily: 'monospace'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: _determinePosition,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Cập nhật vị trí"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan,
                    foregroundColor: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          // Phần 2: La bàn (Magnetometer)
          Expanded(
            child: StreamBuilder<MagnetometerEvent>(
              stream: magnetometerEventStream(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                      child: CircularProgressIndicator());
                }

                final event = snapshot.data!;
                // Tính góc hướng bắc (Azimuth) dùng hàm atan2
                // atan2(y, x) trả về Radian từ -π đến π
                double heading = atan2(event.y, event.x);

                // Chuyển sang độ (0-360)
                double headingDegrees = heading * 180 / pi;
                if (headingDegrees < 0) headingDegrees += 360;

                // Xác định hướng chính (N, S, E, W, ...)
                String direction = _getDirection(headingDegrees);

                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      const Text(
                        "🧭 LA BÀN ĐIỆN TỬ",
                        style: TextStyle(
                            color: Colors.cyan,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 30),
                      // Hiển thị góc độ
                      Text(
                        "${headingDegrees.toStringAsFixed(0)}°",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 60,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        direction,
                        style: const TextStyle(
                            color: Colors.orangeAccent, fontSize: 24),
                      ),
                      const SizedBox(height: 40),
                      // Vẽ la bàn xoay
                      SizedBox(
                        width: 250,
                        height: 250,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Hình tròn nền
                            Container(
                              width: 250,
                              height: 250,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.cyan, width: 2),
                                color: Colors.grey[900],
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Chữ N (Bắc) ở trên
                                  Positioned(
                                    top: 10,
                                    child: const Text(
                                      "N",
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  // Chữ S (Nam) ở dưới
                                  Positioned(
                                    bottom: 10,
                                    child: const Text(
                                      "S",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 20),
                                    ),
                                  ),
                                  // Chữ E (Đông) ở phải
                                  Positioned(
                                    right: 10,
                                    child: const Text(
                                      "E",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 20),
                                    ),
                                  ),
                                  // Chữ W (Tây) ở trái
                                  Positioned(
                                    left: 10,
                                    child: const Text(
                                      "W",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 20),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Kim chỉ bắc xoay theo heading
                            // Transform.rotate nhận vào Radian, xoay âm = ngược chiều kim đồng hồ
                            Transform.rotate(
                              angle: -heading,
                              child: Container(
                                width: 6,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Hiển thị giá trị từ trường (Debug)
                      Text(
                        "X: ${event.x.toStringAsFixed(1)}, Y: ${event.y.toStringAsFixed(1)}, Z: ${event.z.toStringAsFixed(1)}",
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12, fontFamily: 'monospace'),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Hàm chuyển độ sang hướng chính
  String _getDirection(double degrees) {
    if (degrees >= 337.5 || degrees < 22.5) return "Bắc (N)";
    if (degrees >= 22.5 && degrees < 67.5) return "Đông Bắc (NE)";
    if (degrees >= 67.5 && degrees < 112.5) return "Đông (E)";
    if (degrees >= 112.5 && degrees < 157.5) return "Đông Nam (SE)";
    if (degrees >= 157.5 && degrees < 202.5) return "Nam (S)";
    if (degrees >= 202.5 && degrees < 247.5) return "Tây Nam (SW)";
    if (degrees >= 247.5 && degrees < 292.5) return "Tây (W)";
    if (degrees >= 292.5 && degrees < 337.5) return "Tây Bắc (NW)";
    return "?";
  }
}

