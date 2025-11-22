// SEJOURNI - simple Airbnb-style Flutter demo
// Single-file demo app. Copy to `lib/main.dart` in a Flutter project and run `flutter run`.

import 'package:flutter/material.dart';

void main() => runApp(SEJOURNIApp());

const navy = Color(0xFF0B2545); // bleu nuit profond
const accent = Color(0xFF1E88E5);

class SEJOURNIApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SEJOURNI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: navy,
        colorScheme: ColorScheme.fromSwatch().copyWith(primary: navy, secondary: accent),
        scaffoldBackgroundColor: const Color(0xFF0B2545),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(56, 0, 0, 0),
          elevation: 0,
          iconTheme: IconThemeData(color: const Color.fromARGB(255, 255, 255, 255)),
          titleTextStyle: TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _query = '';

  final List<Map<String, dynamic>> listings = [
  {
    'title': 'Appartement Palmier – Vue sur mer',
    'price': '45 000 DZD/nuit',
    'image': 'https://picsum.photos/seed/oran1/600/400',
    'subtitle': '2 chambres · 4 personnes · Front de mer',
    'description': 'Bel appartement lumineux avec balcon donnant sur la mer. Cuisine moderne, Wi-Fi rapide et parking privé. Idéal pour les vacances.'
  },
  {
    'title': 'Studio Cosy – Centre-ville',
    'price': '28 000 DZD/nuit',
    'image': 'https://picsum.photos/seed/oran2/600/400',
    'subtitle': '1 chambre · 2 personnes · Oran-centre',
    'description': 'Petit studio moderne et bien décoré, à deux pas du centre-ville. Parfait pour un séjour professionnel ou un week-end.'
  },
  {
    'title': 'Appartement Familial – Akid Lotfi',
    'price': '40 000 DZD/nuit',
    'image': 'https://picsum.photos/seed/oran3/600/400',
    'subtitle': '3 chambres · 6 personnes · Quartier calme',
    'description': 'Grand appartement familial proche des commerces. Cuisine équipée, climatisation et espace salon convivial.'
  },
  {
    'title': 'Loft Moderne – Oran Marina',
    'price': '60 000 DZD/nuit',
    'image': 'https://picsum.photos/seed/oran4/600/400',
    'subtitle': '2 chambres · 4 personnes · Vue port',
    'description': 'Loft design avec vue sur la marina d’Oran. Très lumineux, décor élégant et terrasse panoramique sur le port.'
  },
  {
    'title': 'Maison Andalouse – Les Planteurs',
    'price': '75 000 DZD/nuit',
    'image': 'https://picsum.photos/seed/oran5/600/400',
    'subtitle': 'Maison entière · 8 personnes · Jardin privé',
    'description': 'Maison traditionnelle andalouse avec patio et jardin privé. Parfaite pour les familles ou les grands groupes.'
  },
  {
    'title': 'Studio Étudiant – Maraval',
    'price': '22 000 DZD/nuit',
    'image': [
      'assets/images/oran1.jpg',
      'assets/images/oran2.jpg',
      'assets/images/oran3.jpg',
    ],
    'subtitle': '1 chambre · 1 personne · Proche université',
    'description': 'Studio simple et pratique, idéal pour les étudiants. Proche de l’université et des transports.'
  },
  {
    'title': 'Appartement Luxe – Canastel',
    'price': '85 000 DZD/nuit',
    'image': 'https://picsum.photos/seed/oran7/600/400',
    'subtitle': '3 chambres · 6 personnes · Vue panoramique',
    'description': 'Appartement haut standing avec grande terrasse et vue panoramique sur la ville. Services premium inclus.'
  },
  {
    'title': 'Maison Bord de Mer – Aïn El Turk',
    'price': '70 000 DZD/nuit',
    'image': 'https://picsum.photos/seed/oran8/600/400',
    'subtitle': 'Maison entière · 5 personnes · Pieds dans l’eau',
    'description': 'Charmante maison en bord de mer, à quelques mètres de la plage. Idéale pour un séjour détente en famille.'
  },
];

  @override
  Widget build(BuildContext context) {
    final filtered = listings.where((l) => l['title']!.toLowerCase().contains(_query.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SéJouRni',
          style: TextStyle(
            fontFamily: 'cursive',
            fontSize: 45,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(icon: Icon(Icons.favorite_border), onPressed: () {}),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: Text('Trouve ton logement à Oran', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 202, 202, 202))),
            ),

            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Material(
                elevation: 2,
                color: const Color.fromARGB(255, 202, 202, 202),
                borderRadius: BorderRadius.circular(12),
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'Rechercher (ex: cosy, centre-ville, plage...)',
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: IconButton(icon: Icon(Icons.filter_list), onPressed: () {}),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  ),
                ),
              ),
            ),

            SizedBox(height: 12),

            // Horizontal categories (simple)
            SizedBox(
              height: 86,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 12),
                scrollDirection: Axis.horizontal,
                children: [
                  SizedBox(width: 4),
                  CategoryChip(icon: Icons.home, label: 'Appart'),
                  CategoryChip(icon: Icons.villa, label: 'Maison'),
                  CategoryChip(icon: Icons.beach_access, label: 'Plage'),
                  CategoryChip(icon: Icons.workspaces, label: 'Travail'),
                  CategoryChip(icon: Icons.star, label: 'Popular'),
                ],
              ),
            ),

            SizedBox(height: 8),

            // Listing grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.width > 720 ? 3 : 2,
                    childAspectRatio: 0.74,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (ctx, i) {
                    final item = filtered[i];
                    return ListingCard(
                      title: item['title'] ?? "Titre inconnu",
                      price: item['price'] ?? "0€",
                      subtitle: item['subtitle'] ?? "",
                      imageUrl: item['image'] ?? "https://via.placeholder.com/150",
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => DetailPage(data: item)),
                      )
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 234, 41, 41),
        currentIndex: _selectedIndex,
        selectedItemColor: navy,
        unselectedItemColor: Colors.grey[600],
        onTap: (i) => setState(() => _selectedIndex = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explorer'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favoris'),
          BottomNavigationBarItem(icon: Icon(Icons.message_outlined), label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: accent,
        onPressed: () {},
        icon: Icon(Icons.add),
        label: Text('Publier'),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const CategoryChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: Column(
        children: [
          Material(
            color: const Color.fromARGB(255, 202, 202, 202),
            elevation: 2,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: EdgeInsets.all(12),
              child: Icon(icon, color: navy),
            ),
          ),
          SizedBox(height: 6),
          Text(label, style: TextStyle(color: const Color.fromARGB(255, 202, 202, 202)))
        ],
      ),
    );
  }
}

class ListingCard extends StatelessWidget {
  final String title, price, subtitle, imageUrl;
  final VoidCallback onTap;
  const ListingCard({required this.title, required this.price, required this.subtitle, required this.imageUrl, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 3,
        color: const Color.fromARGB(255, 202, 202, 202),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: Image.network(imageUrl, fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(color: Colors.grey[300], child: Center(child: Icon(Icons.photo, size: 40)))),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.w600, color: navy)),
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(subtitle, style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 12), overflow: TextOverflow.ellipsis)),
                      Text(price, style: TextStyle(fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 0, 0, 0))),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> data;
  const DetailPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Détails'),
        backgroundColor: const Color.fromARGB(255, 11, 37, 69),
        elevation: 0,
      ),
        body: Container(
        color: const Color.fromARGB(255, 11, 37, 69), // <- new background color
        child: ListView(
        children: [
          Image.network(data['image']!, height: 260, width: double.infinity, fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(color: Colors.grey[300], height: 260)),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['title']!, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: const Color.fromARGB(255, 202, 202, 202))),
                SizedBox(height: 8),
                Text(data['subtitle']!, style: TextStyle(color: Colors.grey[700])),
                SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber),
                    SizedBox(width: 6),
                    Text('4.8 (120 avis)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w300, color: Colors.white)),
                    //Text('4.8 (120 avis)')//
                  ],
                ),
                SizedBox(height: 16),
                Text('Description', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                SizedBox(height: 8),
                Text(
                data['description']!,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.white),
              ),
                SizedBox(height: 20),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 202, 202, 202), padding: EdgeInsets.symmetric(vertical: 14)),
                  onPressed: () {},
                  icon: Icon(Icons.send),
                  label: Text('Réserver maintenant - ${data['price']!}', style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0))))
              ],
            ),
          )
          ]
        ),
        )
      );
  }
}
