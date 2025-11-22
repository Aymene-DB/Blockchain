import 'package:flutter/material.dart';
import '../main.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> data;
  const DetailPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    // On crée toujours une liste d'images propre
    final List<String> images = data['images'] != null
        ? List<String>.from(data['images'])
        : [data['image'] ?? "https://via.placeholder.com/600"];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          data['title'] ?? 'Détails',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: navy,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: navy,
      body: ListView(
        children: [
          // ✅ Carrousel d'images
          SizedBox(
            height: 260,
            child: PageView.builder(
              itemCount: images.length,
              itemBuilder: (context, index) {
                final img = images[index];
                // Si c’est un asset local
                if (img.startsWith('assets/')) {
                  return Image.asset(
                    img,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image, size: 60),
                    ),
                  );
                }
                // Sinon, c’est une image réseau
                return Image.network(
                  img,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, size: 60),
                  ),
                );
              },
            ),
          ),

          // ✅ Contenu texte
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['title'] ?? '',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data['subtitle'] ?? '',
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 16),

                const Text(
                  'Description',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data['description'] ?? '',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 20),

                // ✅ Bouton Réserver
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.send, color: navy),
                  label: Text(
                    'Réserver maintenant - ${data['price'] ?? ''}',
                    style: const TextStyle(color: navy),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
