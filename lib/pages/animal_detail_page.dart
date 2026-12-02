import 'package:flutter/material.dart';

import '../models/animal.dart';

class AnimalDetailPage extends StatelessWidget {
  final Animal animal;

  // Constructor menerima object Animal dari HomePage.
  const AnimalDetailPage({super.key, required this.animal});

  // Membuat satu baris informasi agar semua data hewan tersusun rapi.
  // Parameter label adalah nama data, sedangkan value adalah isinya.
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black87, fontSize: 16),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(animal.name),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Kembali',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            animal.image,
            height: 240,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 240,
              child: Icon(Icons.image_not_supported, size: 64),
            ),
          ),
          const SizedBox(height: 20),
          _infoRow('Name', animal.name),
          _infoRow('Type', animal.type),
          _infoRow('Weight', '${animal.weight} kg'),
          _infoRow('Habitat', animal.habitat.join(', ')),
          _infoRow('Height', '${animal.height} cm'),
          _infoRow('Activities', animal.activities.join(', ')),
          _infoRow('Image', animal.image),
        ],
      ),
    );
  }
}