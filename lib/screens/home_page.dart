import 'package:flutter/material.dart';
import '../data/app_data.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu, color: Colors.black87),
        title: const Text('JogjaCulina', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)), //
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text('Sugeng Rawuh,', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepOrange)), //
          const Text('Ready to explore the flavors of Yogyakarta today?', style: TextStyle(fontSize: 14, color: Colors.grey)), //
          const SizedBox(height: 20),
          
          // Banner Gudeg Yu Djum
          Container(
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=800&q=80'), // Dummy ilustrasi Gudeg
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black45, BlendMode.darken),
              ),
            ),
            padding: const EdgeInsets.all(16.0),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('Special Gudeg Yu Djum', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)), //
                Text('Experience the legendary taste of Jogja\'s sweetest tradition.', style: TextStyle(color: Colors.white70, fontSize: 14)), //
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          const Text('Trending Now', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), //
          const SizedBox(height: 12),
          // Mengambil 2 data pertama dari app_data
          ...AppData.culinaryList.take(2).map((item) => Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(item.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 16),
                      Text(' ${item.rating}  •  ', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Icon(Icons.location_on, color: Colors.grey[600], size: 16),
                      Text(' ${item.distance}'),
                    ],
                  )
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}