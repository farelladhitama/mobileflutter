import 'package:flutter/material.dart';
import 'cloud_process_page.dart';

class PilihGambarPage extends StatefulWidget {
  const PilihGambarPage({super.key});

  @override
  State<PilihGambarPage> createState() => _PilihGambarPageState();
}

class _PilihGambarPageState extends State<PilihGambarPage> {
  String? _selectedImagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE9FF),
      appBar: AppBar(
        title: const Text(
          "Pilih Gambar",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.purple,
      ),
      body: Center( // 🔹 Tambahkan ini agar seluruh konten di tengah horizontal
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center, // 🔹 Pastikan rata tengah horizontal
            children: [
              // Preview gambar
              Container(
                height: 250,
                width: 250,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade400),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: _selectedImagePath == null
                      ? const Center(
                          child: Text(
                            "Belum ada gambar dipilih",
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : Image.asset(
                          _selectedImagePath!,
                          fit: BoxFit.cover,
                        ),
                ),
              ),

              const SizedBox(height: 40),

              // Tombol pilih gambar
              ElevatedButton.icon(
                icon: const Icon(Icons.photo_library_outlined, color: Colors.white),
                label: const Text(
                  "Pilih dari Galeri",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD77BFF),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                ),
                onPressed: () {
                  setState(() {
                    _selectedImagePath = "assets/sample muka.jpeg";
                  });
                },
              ),

              const SizedBox(height: 20),

              // Tombol simpan dan lanjutkan
              ElevatedButton.icon(
                icon: const Icon(Icons.cloud_upload_outlined, color: Colors.white),
                label: const Text(
                  "Simpan dan Lanjutkan",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                ),
                onPressed: () {
                  if (_selectedImagePath == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Silakan pilih gambar terlebih dahulu!"),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CloudProcessPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
