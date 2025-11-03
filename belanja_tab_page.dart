import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'cart_page.dart';

class BelanjaTabPage extends StatefulWidget {
  const BelanjaTabPage({super.key});

  @override
  State<BelanjaTabPage> createState() => _BelanjaTabPageState();
}

class _BelanjaTabPageState extends State<BelanjaTabPage> {
  Map<String, dynamic>? allProducts;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    final jsonString = await rootBundle.loadString('assets/products.json');
    setState(() {
      allProducts = json.decode(jsonString);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (allProducts == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.teal)),
      );
    }

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text("Kategori Belanja"),
          centerTitle: true,
          backgroundColor: Colors.teal,
          leading: const SizedBox(width: 40),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartPage()),
                  );
                },
              ),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: "Belanja"),
              Tab(text: "Snack"),
              Tab(text: "Minuman"),
              Tab(text: "Lainnya"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildGrid(allProducts!['belanja'], context),
            buildGrid(allProducts!['snack'], context),
            buildGrid(allProducts!['minuman'], context),
            buildGrid(allProducts!['lainnya'], context),
          ],
        ),
      ),
    );
  }

  Widget buildGrid(List<dynamic> items, BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 100,
                      child: Image.asset(
                        item['image'],
                        fit: BoxFit.contain,
                        width: double.infinity,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text("Rp ${item['price']}", style: const TextStyle(color: Colors.teal)),
                    const SizedBox(height: 6),
                    ElevatedButton(
                      onPressed: () {
                        Provider.of<CartProvider>(context, listen: false).addItem(
                          item['name'],
                          item['price'],
                          item['image'],
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${item['name']} ditambahkan ke keranjang")),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        minimumSize: const Size.fromHeight(35),
                      ),
                      child: const Text("Tambahkan"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
