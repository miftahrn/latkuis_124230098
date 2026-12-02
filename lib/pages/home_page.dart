import 'package:flutter/material.dart';

import '../data/animals_data.dart';
import '../models/animal.dart';
import 'animal_detail_page.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Membuka halaman detail dengan mengirim object Animal yang dipilih.
  // Parameter animal berisi data dari item yang ditekan pengguna.
  // Hasilnya adalah halaman detail yang tampil di atas HomePage.
  void _openAnimalDetail(BuildContext context, Animal animal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AnimalDetailPage(animal: animal),
      ),
    );
  }

  // Fungsi untuk mengakhiri sesi pengguna.
  // Mengganti HomePage dengan LoginPage agar pengguna harus login kembali.
  void _logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Data Hewan'),
        actions: [
          IconButton(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: dummyAnimals.length,
        itemBuilder: (context, index) {
          final Animal animal = dummyAnimals[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _openAnimalDetail(context, animal),
              child: Row(
                children: [
                  Image.network(
                    animal.image,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                      width: 120,
                      height: 120,
                      child: Icon(Icons.image_not_supported, size: 40),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            animal.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text('Tipe: ${animal.type}'),
                          Text('Habitat: ${animal.habitat.join(', ')}'),
                        ],
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}