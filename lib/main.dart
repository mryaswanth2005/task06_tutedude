import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Advanced UI Widgets',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: const AppBarTheme(elevation: 8, centerTitle: true),
      ),
      home: const MyHomePage(title: 'Advanced UI Widgets Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// Model for list items
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final IconData icon;
  final Color color;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.icon,
    required this.color,
  });
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  late List<Product> products;
  String _selectedItem = 'None';
  int _tapCount = 0;

  @override
  void initState() {
    super.initState();
    // Initialize sample data
    products = [
      Product(
        id: 1,
        name: 'Flutter App',
        description: 'Build beautiful apps',
        price: 9.99,
        icon: Icons.flutter_dash,
        color: Colors.blue,
      ),
      Product(
        id: 2,
        name: 'Web Design',
        description: 'Create responsive websites',
        price: 14.99,
        icon: Icons.language,
        color: Colors.green,
      ),
      Product(
        id: 3,
        name: 'UI Kit',
        description: 'Premium design components',
        price: 19.99,
        icon: Icons.palette,
        color: Colors.orange,
      ),
      Product(
        id: 4,
        name: 'Mobile Dev',
        description: 'Cross-platform development',
        price: 24.99,
        icon: Icons.phone_android,
        color: Colors.purple,
      ),
      Product(
        id: 5,
        name: 'Backend API',
        description: 'Scalable server solutions',
        price: 29.99,
        icon: Icons.storage,
        color: Colors.red,
      ),
      Product(
        id: 6,
        name: 'Cloud Services',
        description: 'Deploy to cloud platforms',
        price: 34.99,
        icon: Icons.cloud,
        color: Colors.cyan,
      ),
      Product(
        id: 7,
        name: 'Database Design',
        description: 'Efficient data management',
        price: 39.99,
        icon: Icons.storage,
        color: Colors.amber,
      ),
      Product(
        id: 8,
        name: 'Security Module',
        description: 'Protect your data',
        price: 44.99,
        icon: Icons.security,
        color: Colors.pink,
      ),
    ];
  }

  void _onItemTap(Product product) {
    setState(() {
      _selectedItem = product.name;
      _tapCount++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tapped: ${product.name}'),
        duration: const Duration(milliseconds: 800),
      ),
    );
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedIndex = index;
      _tapCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), elevation: 4),
      body: _selectedIndex == 0 ? _buildListView() : _buildGridView(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'List View'),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Grid View',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Total Taps: $_tapCount | Last Item: $_selectedItem',
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        tooltip: 'Show Stats',
        child: const Icon(Icons.info),
      ),
    );
  }

  // Build ListView with Card and ListTile
  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: product.color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(product.icon, color: product.color, size: 28),
            ),
            title: Text(
              product.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text(
              product.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: product.color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: TextStyle(
                  color: product.color,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            onTap: () => _onItemTap(product),
            hoverColor: product.color.withOpacity(0.05),
          ),
        );
      },
    );
  }

  // Build GridView with Card items
  Widget _buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return GestureDetector(
          onTap: () => _onItemTap(product),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon container
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: product.color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(product.icon, color: product.color, size: 32),
                  ),
                ),
                // Content
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      Text(
                        product.name,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.description,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                // Price button
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: product.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: product.color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
