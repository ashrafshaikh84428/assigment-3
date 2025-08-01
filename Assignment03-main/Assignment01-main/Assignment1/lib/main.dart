import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plant Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey[100],
        fontFamily: 'Sans',
      ),
      home: const PlantHomePage(),
    );
  }
}

class Plant {
  final String name;
  final String category;
  final String imageUrl;
  final double price;
  bool isFavorite;

  Plant(
      {required this.name,
      required this.category,
      required this.imageUrl,
      required this.price,
      this.isFavorite = false});
}

final List<Plant> plants = [
  Plant(
      name: "Aloe Vera",
      category: "Indoor",
      imageUrl: "https://images.unsplash.com/photo-1616627981030-0b80ad6e4b07",
      price: 15.0),
  Plant(
      name: "Cactus",
      category: "Outdoor",
      imageUrl: "https://images.unsplash.com/photo-1598899134739-40ff8e0840e3",
      price: 20.0),
  Plant(
      name: "Snake Plant",
      category: "Indoor",
      imageUrl: "https://images.unsplash.com/photo-1604859485414-0e538f57f189",
      price: 18.0),
  Plant(
      name: "Monstera",
      category: "Indoor",
      imageUrl: "https://images.unsplash.com/photo-1621474527930-cf370e5a7490",
      price: 25.0),
  Plant(
      name: "Succulent",
      category: "Outdoor",
      imageUrl: "https://images.unsplash.com/photo-1501004318641-b39e6451bec6",
      price: 12.0),
];

List<Plant> cartItems = [];
List<Plant> favoriteItems = [];

class PlantHomePage extends StatefulWidget {
  const PlantHomePage({super.key});

  @override
  State<PlantHomePage> createState() => _PlantHomePageState();
}

class _PlantHomePageState extends State<PlantHomePage> {
  void toggleFavorite(Plant plant) {
    setState(() {
      plant.isFavorite = !plant.isFavorite;
      if (plant.isFavorite) {
        favoriteItems.add(plant);
      } else {
        favoriteItems.remove(plant);
      }
    });
  }

  void addToCart(Plant plant) {
    setState(() => cartItems.add(plant));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${plant.name} added to cart')),
    );
  }

  void openCartPage() {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const CartPage()));
  }

  void openFavoritesPage() {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const FavoritesPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hello Mia 🌱'),
        actions: [
          IconButton(
              onPressed: openFavoritesPage, icon: const Icon(Icons.favorite)),
          Stack(
            children: [
              IconButton(
                  onPressed: openCartPage,
                  icon: const Icon(Icons.shopping_cart)),
              if (cartItems.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                      child: Text('${cartItems.length}',
                          style: const TextStyle(
                              fontSize: 10, color: Colors.white))),
                )
            ],
          ),
        ],
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text('Find your favorite plant',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: ['All', 'Indoor', 'Outdoor', 'Succulents']
                    .map((c) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                              color: Colors.green[100],
                              borderRadius: BorderRadius.circular(20)),
                          child: Center(child: Text(c)),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 240,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: plants
                    .map((plant) => GestureDetector(
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => PlantDetailPage(
                                      plant: plant,
                                      onAdd: () => addToCart(plant),
                                      onFav: () => toggleFavorite(plant)))),
                          child: Container(
                            width: 160,
                            margin: const EdgeInsets.only(right: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                    offset: Offset(0, 2))
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(16)),
                                  child: Image.network(plant.imageUrl,
                                      height: 120,
                                      width: double.infinity,
                                      fit: BoxFit.cover),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(plant.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text('\$${plant.price}',
                                      style:
                                          const TextStyle(color: Colors.grey)),
                                ),
                              ],
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  const Icon(Icons.local_shipping,
                      size: 40, color: Colors.green),
                  const SizedBox(width: 16),
                  const Expanded(
                      child: Text('Free Shipping on all orders!',
                          style: TextStyle(fontSize: 16)))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class PlantDetailPage extends StatelessWidget {
  final Plant plant;
  final VoidCallback onAdd;
  final VoidCallback onFav;
  const PlantDetailPage(
      {super.key,
      required this.plant,
      required this.onAdd,
      required this.onFav});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Details"),
          backgroundColor: Colors.green[700],
          actions: [
            IconButton(
              icon: Icon(
                  plant.isFavorite ? Icons.favorite : Icons.favorite_border),
              onPressed: () {
                onFav();
                Navigator.pop(context);
              },
            )
          ]),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(plant.imageUrl, height: 150))),
            const SizedBox(height: 16),
            Text(plant.name,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(plant.category, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            Text('\$${plant.price}',
                style: const TextStyle(fontSize: 20, color: Colors.green)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Column(children: [Icon(Icons.wb_sunny), Text("Light")]),
                Column(children: [Icon(Icons.opacity), Text("Water")]),
                Column(children: [Icon(Icons.thermostat), Text("Temp")]),
              ],
            ),
            const SizedBox(height: 20),
            const Text("Description",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text(
                "This beautiful plant will brighten up any room. Easy to maintain and great for indoor air."),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  onAdd();
                  Navigator.pop(context);
                },
                child: const Text("Add to Cart"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Your Cart"), backgroundColor: Colors.green[700]),
      body: ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          final item = cartItems[index];
          return ListTile(
            leading: Image.network(item.imageUrl, width: 40),
            title: Text(item.name),
            trailing: Text('\$${item.price}'),
          );
        },
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Favorites"), backgroundColor: Colors.green[700]),
      body: ListView.builder(
        itemCount: favoriteItems.length,
        itemBuilder: (context, index) {
          final item = favoriteItems[index];
          return ListTile(
            leading: Image.network(item.imageUrl, width: 40),
            title: Text(item.name),
            subtitle: Text(item.category),
            trailing: Text('\$${item.price}'),
          );
        },
      ),
    );
  }
}
