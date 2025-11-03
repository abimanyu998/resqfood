import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:async';
import 'payment_page.dart';

class CartItem {
  final int id;
  final String name;
  final int price;
  final int quantity;
  final String image;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'quantity': quantity,
      'image': image,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      quantity: map['quantity'],
      image: map['image'],
    );
  }
}

/// Service untuk SQLite + Stream
class CartDatabaseService {
  static Database? _database;
  static final CartDatabaseService instance = CartDatabaseService._internal();
  final StreamController<List<CartItem>> _cartController =
      StreamController<List<CartItem>>.broadcast();

  CartDatabaseService._internal();

  Stream<List<CartItem>> get cartStream => _cartController.stream;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cart.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE cart(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          price INTEGER,
          quantity INTEGER,
          image TEXT
        )
      ''');
    });
  }

  Future<void> fetchCart() async {
    final db = await database;
    final data = await db.query('cart');
    final items = data.map((e) => CartItem.fromMap(e)).toList();
    _cartController.add(items);
  }

  Future<void> addItem(String name, int price, String image) async {
    final db = await database;
    final existing = await db.query('cart', where: 'name = ?', whereArgs: [name]);

    if (existing.isNotEmpty) {
      await db.update(
        'cart',
        {'quantity': (existing.first['quantity'] as int) + 1},
        where: 'name = ?',
        whereArgs: [name],
      );
    } else {
      await db.insert('cart', {
        'name': name,
        'price': price,
        'quantity': 1,
        'image': image,
      });
    }
    await fetchCart();
  }

  Future<void> increaseQuantity(String name) async {
    final db = await database;
    await db.rawUpdate(
      'UPDATE cart SET quantity = quantity + 1 WHERE name = ?',
      [name],
    );
    await fetchCart();
  }

  Future<void> decreaseQuantity(String name) async {
    final db = await database;
    final data = await db.query('cart', where: 'name = ?', whereArgs: [name]);
    if (data.isNotEmpty && (data.first['quantity'] as int) > 1) {
      await db.rawUpdate(
        'UPDATE cart SET quantity = quantity - 1 WHERE name = ?',
        [name],
      );
    } else {
      await db.delete('cart', where: 'name = ?', whereArgs: [name]);
    }
    await fetchCart();
  }

  Future<void> removeItem(String name) async {
    final db = await database;
    await db.delete('cart', where: 'name = ?', whereArgs: [name]);
    await fetchCart();
  }

  Future<int> getTotalPrice() async {
    final db = await database;
    final result = await db.rawQuery('SELECT SUM(price * quantity) as total FROM cart');
    return result.first['total'] != null ? result.first['total'] as int : 0;
  }

  void dispose() {
    _cartController.close();
  }
}

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _cartDB = CartDatabaseService.instance;
  final currencyFormat =
      NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  @override
  void initState() {
    super.initState();
    _cartDB.fetchCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: StreamBuilder<List<CartItem>>(
        stream: _cartDB.cartStream,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data!;
          if (items.isEmpty) {
            return const Center(
              child: Text("Keranjang masih kosong",
                  style: TextStyle(fontSize: 18)),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 3,
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        title: Text(item.name,
                            style: const TextStyle(fontSize: 16)),
                        subtitle: Text(
                          "${currencyFormat.format(item.price)} x ${item.quantity}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () {
                                _cartDB.decreaseQuantity(item.name);
                              },
                            ),
                            Text(item.quantity.toString(),
                                style: const TextStyle(fontSize: 16)),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () {
                                _cartDB.increaseQuantity(item.name);
                              },
                            ),
                            IconButton(
                              icon:
                                  const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                _cartDB.removeItem(item.name);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              StreamBuilder<List<CartItem>>(
                stream: _cartDB.cartStream,
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const SizedBox();
                  final items = snapshot.data!;
                  final total = items.fold<int>(
                      0, (sum, item) => sum + item.price * item.quantity);
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, -2),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Subtotal",
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold)),
                            Text(
                              currencyFormat.format(total),
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const PaymentPage()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text("Lanjut ke Pembayaran",
                              style: TextStyle(fontSize: 16)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
