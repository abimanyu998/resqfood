// File: lib/providers/order_provider.dart
import 'package:flutter/material.dart';

class OrderItem {
  final String id;
  final String name;
  final int price;
  final String image;
  final int quantity;
  final String status;
  final DateTime orderDate;
  final String details;

  OrderItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
    this.status = 'Menunggu Pembayaran',
    required this.orderDate,
    required this.details,
  });

  OrderItem copyWith({
    String? id,
    String? name,
    int? price,
    String? image,
    int? quantity,
    String? status,
    DateTime? orderDate,
    String? details,
  }) {
    return OrderItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
      status: status ?? this.status,
      orderDate: orderDate ?? this.orderDate,
      details: details ?? this.details,
    );
  }
}

class OrderProvider with ChangeNotifier {
  final List<OrderItem> _orders = [];

  List<OrderItem> get orders => _orders;

  void addOrder({
    required String name,
    required int price,
    required String image,
    required int quantity,
  }) {
    final orderId = 'ORDER_${DateTime.now().millisecondsSinceEpoch}';
    final order = OrderItem(
      id: orderId,
      name: name,
      price: price,
      image: image,
      quantity: quantity,
      orderDate: DateTime.now(),
      details: 'Pesanan $name - Qty: $quantity - Total: Rp ${price * quantity}',
    );
    
    _orders.insert(0, order); // Insert di awal list agar pesanan terbaru di atas
    
    // Debug logging untuk tracking
    debugPrint('=== ORDER PROVIDER DEBUG ===');
    debugPrint('✅ Order added successfully!');
    debugPrint('📦 Order ID: $orderId');
    debugPrint('🍽️ Product: $name');
    debugPrint('💰 Price: Rp $price');
    debugPrint('📊 Quantity: $quantity');
    debugPrint('📸 Image: $image');
    debugPrint('📅 Date: ${order.orderDate}');
    debugPrint('📋 Total orders now: ${_orders.length}');
    debugPrint('============================');
    
    notifyListeners();
  }

  void updateOrderStatus(String orderId, String newStatus) {
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index >= 0) {
      final oldStatus = _orders[index].status;
      _orders[index] = _orders[index].copyWith(status: newStatus);
      
      // Debug logging untuk status update
      debugPrint('=== STATUS UPDATE DEBUG ===');
      debugPrint('🔄 Status updated for order: $orderId');
      debugPrint('📊 Old status: $oldStatus');
      debugPrint('✨ New status: $newStatus');
      debugPrint('📦 Product: ${_orders[index].name}');
      debugPrint('============================');
      
      notifyListeners();
    } else {
      // Debug logging untuk error
      debugPrint('❌ Order not found: $orderId');
    }
  }

  void removeOrder(String orderId) {
    OrderItem? removedOrder;
    
    // Cari order yang akan dihapus
    try {
      removedOrder = _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      debugPrint('❌ Order not found for removal: $orderId');
      return;
    }
    
    // Hapus order
    final initialLength = _orders.length;
    _orders.removeWhere((order) => order.id == orderId);
    final wasRemoved = _orders.length < initialLength;
    
    if (wasRemoved && removedOrder != null) {
      // Debug logging untuk removal
      debugPrint('=== ORDER REMOVAL DEBUG ===');
      debugPrint('🗑️ Order removed: ${removedOrder.name}');
      debugPrint('📋 Total orders now: ${_orders.length}');
      debugPrint('============================');
      
      notifyListeners();
    } else {
      debugPrint('❌ Failed to remove order: $orderId');
    }
  }

  List<OrderItem> getOrdersByStatus(String status) {
    final filteredOrders = _orders.where((order) => order.status == status).toList();
    
    // Debug logging untuk filtering
    debugPrint('=== FILTER DEBUG ===');
    debugPrint('🔍 Filtering by status: $status');
    debugPrint('📊 Found ${filteredOrders.length} orders');
    debugPrint('====================');
    
    return filteredOrders;
  }

  int get totalOrders => _orders.length;

  // Method untuk debugging
  void debugPrintAllOrders() {
    debugPrint('=== ALL ORDERS DEBUG ===');
    debugPrint('📊 Total orders: ${_orders.length}');
    for (int i = 0; i < _orders.length; i++) {
      final order = _orders[i];
      debugPrint('${i + 1}. ${order.name} - ${order.status} - ${order.orderDate}');
    }
    debugPrint('========================');
  }

  // Method untuk clear semua orders (untuk testing)
  void clearAllOrders() {
    final count = _orders.length;
    _orders.clear();
    
    debugPrint('=== CLEAR ALL DEBUG ===');
    debugPrint('🧹 Cleared $count orders');
    debugPrint('📊 Total orders now: ${_orders.length}');
    debugPrint('=======================');
    
    notifyListeners();
  }

  // Method untuk get order by ID
  OrderItem? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      debugPrint('❌ Order not found: $orderId');
      return null;
    }
  }

  // Method untuk check apakah ada orders
  bool get hasOrders => _orders.isNotEmpty;

  // Method untuk get latest order
  OrderItem? get latestOrder {
    if (_orders.isEmpty) return null;
    return _orders.first;
  }
}