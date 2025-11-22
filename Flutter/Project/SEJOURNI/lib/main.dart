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

  final List<Map<String, String>> listings = List.generate(8, (i) => {
        'title': 'Appartement Mobilart #${i + 1} - Oran',
        'price': '${35000 + i * 15} DZD/nuit',
        'image': 'https://picsum.photos/seed/oran${i + 1}/600/400',
        'subtitle': '1 chambre · 2 personnes · Centre-ville'
      });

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
                      title: item['title']!,
                      price: item['price']!,
                      subtitle: item['subtitle']!,
                      imageUrl: item['image']!,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(data: item))),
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
  final Map<String, String> data;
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
                Text('Bel appartement lumineux situé près de la mer. Cuisine équipée, Wi‑Fi rapide, idéal pour un séjour détente.', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.white)),
                //Text('Bel appartement lumineux situé près de la mer. Cuisine équipée, Wi‑Fi rapide, idéal pour un séjour détente.'), color: Colors.white,//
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
