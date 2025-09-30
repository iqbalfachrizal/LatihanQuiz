import 'package:flutter/material.dart';
import 'vehicle_data.dart';

class DetailScreen extends StatelessWidget {
  final Vehicle vehicle;
  const DetailScreen({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(vehicle.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar utama
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                vehicle.imageUrls.isNotEmpty ? vehicle.imageUrls[0] : "",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) =>
                    const Icon(Icons.image_not_supported, size: 100),
              ),
            ),
            const SizedBox(height: 16),

            // Thumbnail carousel kecil
            if (vehicle.imageUrls.length > 1)
              SizedBox(
                height: 80,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: vehicle.imageUrls.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        vehicle.imageUrls[index],
                        width: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) =>
                            const Icon(Icons.broken_image, size: 40),
                      ),
                    );
                  },
                ),
              ),

            const SizedBox(height: 20),

            // Judul & tipe
            Text(
              vehicle.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              vehicle.type,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const Divider(height: 32),

            // Spesifikasi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Mesin: ${vehicle.engine}"),
                Text("Bahan Bakar: ${vehicle.fuelType}"),
              ],
            ),
            const SizedBox(height: 8),
            Text("Harga: ${vehicle.price}",
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo)),

            const Divider(height: 32),

            // Deskripsi
            Text(
              vehicle.description,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
