import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CatalogPage(),
    );
  }
}

class FruitItem {
  final String name;
  final int price;
  bool isSelected;

  FruitItem({required this.name, required this.price, this.isSelected = false});
}

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  List<FruitItem> catalog = [
    FruitItem(name: "Apel", price: 10000),
    FruitItem(name: "Jeruk", price: 8000),
    FruitItem(name: "Mangga", price: 15000),
    FruitItem(name: "Pisang", price: 5000),
    FruitItem(name: "Semangka", price: 20000),
  ];

  int get totalItems => catalog.where((item) => item.isSelected).length;

  int get totalPrice => catalog
      .where((item) => item.isSelected)
      .fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Toko Buah"),
        actions: [
          Row(
            children: [
              const Icon(Icons.shopping_cart),
              Padding(
                padding: const EdgeInsets.only(right: 16.0, left: 4),
                child: Text(
                  totalItems.toString(),
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: catalog.length,
        itemBuilder: (context, index) {
          final item = catalog[index];

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize
                  .min, // penting agar Container tidak mengambil ruang tak perlu
              children: [
                ListTile(
                  title: Text(item.name),
                  subtitle: Text("Rp ${item.price}"),
                  trailing: item.isSelected
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.circle),
                  onTap: () {
                    setState(() {
                      item.isSelected = !item.isSelected;
                    });
                  },
                ),
                const Divider(height: 1, color: Colors.grey),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total Item: $totalItems"),
            ElevatedButton(
              onPressed: totalItems == 0
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PayPage(selectedItems: catalog),
                        ),
                      );
                    },
              child: const Text("Bayar"),
            ),
          ],
        ),
      ),
    );
  }
}

class PayPage extends StatelessWidget {
  final List<FruitItem> selectedItems;

  const PayPage({super.key, required this.selectedItems});

  @override
  Widget build(BuildContext context) {
    final items = selectedItems.where((e) => e.isSelected).toList();
    final total = items.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(title: const Text("Pembayaran")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Item yang dibeli:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(items[index].name),
                    trailing: Text("Rp ${items[index].price}"),
                  );
                },
              ),
            ),
            Text(
              "Total Pembayaran: Rp $total",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Selesai"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
