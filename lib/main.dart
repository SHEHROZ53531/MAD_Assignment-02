import 'package:flutter/material.dart';

void main() {
  runApp(TravelGuideApp());
}

class TravelGuideApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dubai Travel Guide',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> destinations = [
    {
      'name': 'Burj Khalifa',
      'image': 'assets/images/burj_khalifa.jpg',
      'description': 'The tallest building in the world, offering a breathtaking view of Dubai skyline.'
    },
    {
      'name': 'Palm Jumeirah',
      'image': 'assets/images/palm_jumeirah.jpg',
      'description': 'Iconic palm-shaped island known for luxury resorts and scenic beauty.'
    },
    {
      'name': 'Dubai Mall',
      'image': 'assets/images/dubai_mall.jpg',
      'description': 'World’s largest mall featuring aquarium, ice rink, and luxury shopping.'
    },
    {
      'name': 'Burj Al Arab',
      'image': 'assets/images/burj_al_arab.jpg',
      'description': 'A 7-star sail-shaped hotel symbolizing Dubai’s luxury lifestyle.'
    },
    {
      'name': 'Desert Safari',
      'image': 'assets/images/desert_safari.jpg',
      'description': 'Adventure in the desert with dune bashing, camel rides, and BBQ dinner.'
    },
    {
      'name': 'Miracle Garden',
      'image': 'assets/images/miracle_garden.jpg',
      'description': 'World’s largest flower garden with artistic floral designs.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dubai Travel Guide'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => AboutDubaiScreen()));
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blueAccent, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              backgroundColor: Colors.white,
              foregroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              elevation: 10,
            ),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => DestinationList(destinations: destinations)));
            },
            child: const Text("Start Exploring Dubai", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }
}

class DestinationList extends StatelessWidget {
  final List<Map<String, String>> destinations;

  DestinationList({required this.destinations});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Dubai Destinations'),
      ),
      body: ListView.builder(
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final place = destinations[index];
          return Card(
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(place['image']!, width: 80, height: 80, fit: BoxFit.cover),
              ),
              title: Text(place['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(place['description']!, maxLines: 2, overflow: TextOverflow.ellipsis),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DestinationDetail(place: place)));
              },
            ),
          );
        },
      ),
    );
  }
}

class DestinationDetail extends StatelessWidget {
  final Map<String, String> place;

  DestinationDetail({required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(place['name']!),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(place['image']!, fit: BoxFit.cover, width: double.infinity, height: 250),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                place['description']!,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Back", style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AboutDubaiScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Dubai')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'Dubai is one of the most popular tourist destinations in the world, known for its ultramodern architecture, luxurious shopping, and vibrant nightlife. From the towering Burj Khalifa to the desert adventures, Dubai offers a perfect mix of culture and innovation.',
          style: TextStyle(fontSize: 16, height: 1.6),
        ),
      ),
    );
  }
}
