import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/app_data.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  String selectedCategory = 'Semua';
  
  // Menambahkan daftar filter menjadi 8 kategori spesifik
  final List<String> categories = [
    'Semua', 
    'Tradisional', 
    'Street Food', 
    'Minuman', 
    'Oleh-oleh', 
    'Camilan', 
    'Bakaran', 
    'Pedas Gurih'
  ];

  @override
  Widget build(BuildContext context) {
    // Logika filter disesuaikan agar membaca 'category' dan juga 'tag' dari app_data
    final filteredList = selectedCategory == 'Semua' 
        ? AppData.culinaryList 
        : AppData.culinaryList.where((item) => 
            item.category == selectedCategory || item.tag == selectedCategory
          ).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Kategori Kuliner', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Column(
        children: [
          // Filter Kategori (Bisa di-scroll ke samping)
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: Colors.deepOrange,
                    labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = cat;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          // Daftar Makanan (Menampilkan Foto)
          Expanded(
            child: ListView.builder(
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                final item = filteredList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 60),
                      ),
                    ),
                    title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${item.category} • ${item.tag}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // Pergi ke Halaman Detail
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) => CulinaryDetailPage(culinary: item),
                      ));
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// HALAMAN DETAIL KULINER (Memunculkan Peta)
class CulinaryDetailPage extends StatelessWidget {
  final Culinary culinary;

  const CulinaryDetailPage({super.key, required this.culinary});

  // Fungsi membuka link Google Maps
  Future<void> _openGoogleMaps(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Tidak dapat membuka peta $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(culinary.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Foto Makanan Besar
            Image.asset(
              culinary.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 250,
                color: Colors.grey[300],
                child: const Icon(Icons.image, size: 100, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          culinary.name, 
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        )
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.orange),
                          Text(culinary.rating, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(culinary.description, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 16),
                  const Text('Alamat:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(culinary.address, style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 24),
                  
                  // Tombol Google Maps
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.map),
                      label: const Text('Buka di Google Maps', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      onPressed: () => _openGoogleMaps(culinary.mapsUrl),
                    ),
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