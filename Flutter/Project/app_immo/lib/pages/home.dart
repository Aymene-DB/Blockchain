import 'package:flutter/material.dart';
import '../widgets/category_chip.dart';
import '../widgets/listing_card.dart';
import 'detail.dart';
import '../main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _query = '';

  final List<Map<String, dynamic>> listings = [
    {
      'title': 'Appartement Mobilart – Vue sur mer',
      'price': '45 000 DZD/nuit',
      'images': [
        'assets/images/mob3.JPG',
        'assets/images/mob2.JPG',
        'assets/images/mob1.JPG',
      ],
      'subtitle': '2 chambres · 4 personnes · Front de mer',
      'description': 'Bel appartement lumineux avec balcon donnant sur la mer. Cuisine moderne, Wi-Fi rapide et parking privé.',
    },
    {
      'title': 'Studio Étudiant – Maraval',
      'price': '22 000 DZD/nuit',
      'images': [
        'assets/images/oran1.jpg',
        'assets/images/oran2.jpg',
        'assets/images/oran3.jpg',
      ],
      'subtitle': '1 chambre · 1 personne · Proche université',
      'description': 'Studio simple et pratique, idéal pour les étudiants. Proche de l’université et des transports.',
    },
    {
      'title': 'Appartement Luxe – Canastel',
      'price': '85 000 DZD/nuit',
      'images': [
        'assets/images/oran1.jpg',
        'assets/images/oran2.jpg',
        'assets/images/oran3.jpg',
      ],
      'subtitle': '3 chambres · 6 personnes · Vue panoramique',
      'description': 'Appartement haut standing avec grande terrasse et vue panoramique sur la ville.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SéJouRni',
          style: TextStyle(
            fontFamily: 'cursive',
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {})],
      ),
      body: SafeArea(
        child: _buildBody(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: accent,
        currentIndex: _selectedIndex,
        selectedItemColor: navy,
        unselectedItemColor: const Color.fromARGB(115, 11, 37, 69),
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explorer'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favoris'),
          BottomNavigationBarItem(icon: Icon(Icons.message_outlined), label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        final filtered = listings
            .where((l) => l['title']!.toLowerCase().contains(_query.toLowerCase()))
            .toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: Text(
                'Trouve ton logement à Oran',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Material(
                elevation: 2,
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(
                    hintText: 'Rechercher (ex: cosy, plage...)',
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 86,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  CategoryChip(icon: Icons.home, label: 'Appart'),
                  CategoryChip(icon: Icons.villa, label: 'Maison'),
                  CategoryChip(icon: Icons.beach_access, label: 'Plage'),
                  CategoryChip(icon: Icons.workspaces, label: 'Travail'),
                  CategoryChip(icon: Icons.star, label: 'Popular'),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: GridView.builder(
                  itemCount: filtered.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.width > 720 ? 3 : 2,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                    childAspectRatio: 0.63,
                  ),
                  itemBuilder: (ctx, i) {
                    final item = filtered[i];
                    return ListingCard(
                      title: item['title'] ?? "Titre inconnu",
                      price: item['price'] ?? "0 DZD",
                      subtitle: item['subtitle'] ?? "",
                      imageUrl: item['image'] ?? (item['images'] != null ? item['images'][0] : "https://via.placeholder.com/150"),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailPage(data: item)),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );

      case 1:
        return const Center(child: Text('Favoris', style: TextStyle(color: Colors.white, fontSize: 24)));
      case 2:
        return const Center(child: Text('Messages', style: TextStyle(color: Colors.white, fontSize: 24)));
      case 3:
        return const Center(child: Text('Profil', style: TextStyle(color: Colors.white, fontSize: 24)));
      default:
        return const SizedBox.shrink();
    }
  }
}
