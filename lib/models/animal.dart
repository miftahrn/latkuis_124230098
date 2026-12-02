// Class untuk menyimpan seluruh informasi satu hewan.
// Constructor menerima data hewan agar object Animal mudah dibuat dan dikirim
// dari satu halaman ke halaman lain.
class Animal {
  final String name;
  final String type;
  final double weight;
  final List<String> habitat;
  final double height;
  final List<String> activities;
  final String image;

  // Constructor untuk mengisi setiap field yang dimiliki oleh Animal.
  Animal({
    required this.name,
    required this.type,
    required this.weight,
    required this.habitat,
    required this.height,
    required this.activities,
    required this.image,
  });
}