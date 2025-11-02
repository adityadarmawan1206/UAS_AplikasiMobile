import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lingkaran dengan gambar kucing di dalamnya
            Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.amber,
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                    "https://i.ibb.co.com/FbzLmmWG/elegant-black-cat-logo-11022232.png",
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              "SELAMAT DATANG",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Ini aplikasi tabungan kucing \n"
              "yang dapat memudahkan anda dalam bertransaksi",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 50),

            // Bullet titik berwarna
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildBullet(Colors.green),
                const SizedBox(width: 10),
                _buildBullet(Colors.greenAccent),
                const SizedBox(width: 10),
                _buildBullet(Colors.greenAccent),
              ],
            ),

            const SizedBox(height: 40),

            // Tombol Continue
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.greenAccent[700],
                padding: const EdgeInsets.symmetric(
                  horizontal: 190,
                  vertical: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                // Arahkan ke halaman lain, misalnya HomePage()
                // Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Lanjut ke halaman berikutnya..."),
                  ),
                );
              },
              child: const Text(
                "Continue",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi pembuat bullet titik berwarna
  static Widget _buildBullet(Color color) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}
