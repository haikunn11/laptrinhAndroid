import 'dart:async';
import 'package:flutter/material.dart';
import 'package:light_sensor/light_sensor.dart';

class LightMeter extends StatefulWidget {
  const LightMeter({super.key});

  @override
  State<LightMeter> createState() => _LightMeterState();
}

class _LightMeterState extends State<LightMeter> {
  int _luxValue = 0;
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _startListening();
  }

  void _startListening() async {
    try {
        final hasSensor = await LightSensor.hasSensor();
        if (hasSensor) {
             _subscription = LightSensor.luxStream().listen((lux) {
                setState(() => _luxValue = lux);
             });
        } else {
             debugPrint("Thiết bị không có cảm biến ánh sáng!");
        }
    } catch (e) {
        debugPrint("Lỗi: $e");
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  // Phân loại độ sáng
  String getLightStatus(int lux) {
      if (lux < 10) return "TỐI OM (Phòng kín)";
      if (lux < 500) return "SÁNG VỪA (Trong nhà)";
      return "RẤT SÁNG (Ngoài trời)";
  }

  // Lấy màu sắc dựa trên độ sáng
  Color getLightColor(int lux) {
    if (lux < 10) return Colors.black87;
    if (lux < 50) return Colors.grey[800]!;
    if (lux < 500) return Colors.grey[600]!;
    if (lux < 1000) return Colors.orange;
    if (lux < 10000) return Colors.orangeAccent;
    return Colors.yellow[200]!;
  }

  @override
  Widget build(BuildContext context) {
    // Tự động thay đổi theme app theo ánh sáng môi trường
    final bool isDark = _luxValue < 50;

    return Scaffold(
      backgroundColor: isDark ? Colors.black87 : Colors.white,
      appBar: AppBar(
        title: const Text("Light Meter - Cảm biến Ánh sáng"),
        backgroundColor: isDark ? Colors.black54 : Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lightbulb,
              size: 120,
              color: getLightColor(_luxValue),
            ),
            const SizedBox(height: 30),
            Text(
              "$_luxValue",
              style: TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black),
            ),
            Text(
              "LUX",
              style: TextStyle(
                  fontSize: 28,
                  color: isDark ? Colors.white70 : Colors.black54),
            ),
            const SizedBox(height: 30),
            Text(
              getLightStatus(_luxValue),
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black),
            ),
            const SizedBox(height: 50),
            // Thanh tiến trình để hình dung cường độ sáng
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  // Thanh progress
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: (_luxValue / 10000).clamp(0.0, 1.0),
                      minHeight: 12,
                      backgroundColor: isDark ? Colors.grey[700] : Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        getLightColor(_luxValue),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Chú thích độ sáng
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Icon(Icons.dark_mode,
                            color: isDark ? Colors.white : Colors.grey,
                            size: 30,
                          ),
                          Text("Tối",
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.wb_twilight,
                            color: Colors.orange,
                            size: 30,
                          ),
                          Text("Vừa phải",
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.wb_sunny,
                            color: Colors.yellow[600],
                            size: 30,
                          ),
                          Text("Sáng",
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // Ghi chú hướng dẫn
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                "💡 Che cảm biến để làm tối (hoặc tắt đèn)\n🌞 Để máy dưới ánh sáng để làm sáng",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Colors.white54 : Colors.black45,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

