import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Wajib untuk Method Channel

class NativePage extends StatefulWidget {
  const NativePage({super.key});

  @override
  State<NativePage> createState() => _NativePageState();
}

class _NativePageState extends State<NativePage> {
  // 1. MEMBUAT JEMBATAN (MethodChannel)
  // Nama channel harus unik, biasanya menggunakan format domain terbalik
  static const platform = MethodChannel('utd.ac.id/native_jembatan');

  // Variabel untuk menyimpan hasil dari Kotlin
  String _batteryLevel = 'Baterai belum dicek.';

  // 2. Fungsi Dart untuk memanggil Fungsi Kotlin (Ambil Baterai)
  Future<void> _getBatteryLevel() async {
    String batteryLevel;
    try {
      // Dart berteriak ke Kotlin lewat jembatan: "Tolong jalankan fungsi getBatteryLevel!"
      final int result = await platform.invokeMethod('getBatteryLevel');
      batteryLevel = 'Sisa Baterai Anda: $result %';
    } on PlatformException catch (e) {
      batteryLevel = "Gagal membaca baterai: '${e.message}'.";
    }

    // Perbarui UI
    setState(() {
      _batteryLevel = batteryLevel;
    });
  }

  // 3. Fungsi Dart untuk memanggil Fungsi Kotlin (Tampilkan Toast)
  Future<void> _showNativeToast() async {
    try {
      // Kita memanggil 'showToast' dan menitipkan data Map (Pesan)
      await platform.invokeMethod('showToast', {
        "pesan": "Raisya Puspa Kencana - 20123007"
      });
    } on PlatformException catch (e) {
      debugPrint("Gagal Toast: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Integrasi Native Kotlin')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_batteryLevel, 
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _getBatteryLevel,
              child: const Text('Cek Baterai (Via Kotlin)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: _showNativeToast,
              child: const Text('Munculkan Native Toast', 
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}