import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DigitalNameCard(),
    );
  }
}

class DigitalNameCard extends StatelessWidget {
  const DigitalNameCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Background abu-abu terang
      backgroundColor: Colors.grey[200],
      body: Center(
        child: SingleChildScrollView(
          // 8. Menghindari overflow saat mode landscape
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 2. Container putih sebagai "Kartu"
              Container(
                width: 300,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  // Efek bayangan
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                // 3. Menggunakan Column di dalam Container
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 4. CircleAvatar untuk foto profil
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(
                        'https://via.placeholder.com/150', // Gambar dummy
                      ),
                    ),
                    const SizedBox(height: 15),
                    
                    // 5. Text Nama dan Profesi
                    const Text(
                      'Nama Lengkap Anda',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'IT Student / Software Developer',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        letterSpacing: 1.2,
                      ),
                    ),
                    
                    // 6. Garis pemisah
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Divider(
                        thickness: 1,
                        color: Colors.grey,
                        indent: 20,
                        endIndent: 20,
                      ),
                    ),
                    
                    // 7. Row untuk Ikon Email dan Teks
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Padding(
                          padding: EdgeInsets.only(right: 8.0),
                          child: Icon(
                            Icons.email,
                            color: Colors.blueGrey,
                          ),
                        ),
                        Text(
                          'email.anda@example.com',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}