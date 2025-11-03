// Import lainnya tetap sama
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ResqFood/account_info_screen.dart';
import 'package:ResqFood/forum_page.dart';
import 'package:ResqFood/order_page.dart';
import 'package:provider/provider.dart';
import 'belanja_page.dart';
import 'minuman_page.dart';
import 'snack_page.dart';
import 'lainnya_page.dart';
import 'voucher_page.dart';
import 'set_location_page.dart';
import 'cart_page.dart';
import 'profile_page.dart';
import 'resqfood_pay_page.dart';
import 'providers/thema_provider.dart';
import '../pages/belanja_tab_page.dart';

class FoodItem {
  final String name;
  final double price;
  final double rating;
  final double distance;

  FoodItem({
    required this.name,
    required this.price,
    required this.rating,
    required this.distance,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final List<String> promoBanners = [
    'assets/promo2.jpg',
    'assets/promo3.jpg',
    'assets/promo4.jpg',
  ];

  final PageController _pageController = PageController();
  int _selectedIndex = 0;
  int _currentCarousel = 0;
  late Timer _carouselTimer;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  String _selectedFilter = 'Semua';
  final List<String> _filterOptions = [
    'Semua',
    'Harga Termurah',
    'Rating Tertinggi',
    'Jarak Terdekat',
  ];

  final List<FoodItem> foodItems = [
    FoodItem(name: "Ayam Bakar", price: 20000, rating: 4.5, distance: 1.2),
    FoodItem(name: "Martabak Manis", price: 15000, rating: 4.0, distance: 0.8),
    FoodItem(name: "Nasi Goreng", price: 18000, rating: 4.7, distance: 2.0),
    FoodItem(name: "Sate Ayam", price: 22000, rating: 4.3, distance: 1.5),
    FoodItem(name: "Bakso", price: 12000, rating: 4.1, distance: 0.5),
    FoodItem(name: "Rendang", price: 25000, rating: 4.9, distance: 3.5),
    FoodItem(name: "Soto Ayam", price: 16000, rating: 4.4, distance: 1.8),
    FoodItem(name: "Pecel Lele", price: 17000, rating: 4.6, distance: 2.1),
    FoodItem(name: "Nasi Uduk", price: 13000, rating: 4.0, distance: 0.9),
    FoodItem(name: "Mie Goreng", price: 15000, rating: 4.2, distance: 1.3),
    FoodItem(name: "Kwetiau", price: 16000, rating: 4.5, distance: 1.7),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();

    _carouselTimer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_pageController.hasClients) {
        int nextPage = (_currentCarousel + 1) % promoBanners.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _carouselTimer.cancel();
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  List<FoodItem> get filteredFoodItems {
    final items = List<FoodItem>.from(foodItems);
    switch (_selectedFilter) {
      case 'Harga Termurah':
        items.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Rating Tertinggi':
        items.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'Jarak Terdekat':
        items.sort((a, b) => a.distance.compareTo(b.distance));
        break;
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            children: [
              _locationSearchProfileBar(),
              const SizedBox(height: 20),
              _enhancedCarouselSection(),
              const SizedBox(height: 24),
              _enhancedCategoryMenu(),
              const SizedBox(height: 20),
              _enhancedBalanceVoucherSection(),
              const SizedBox(height: 28),
              _enhancedFilterSection(),
              const SizedBox(height: 16),
              _enhancedRecommendationSection(),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.teal.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartPage()),
            );
          },
          backgroundColor: Colors.teal,
          elevation: 0,
          child: const Icon(Icons.shopping_cart, size: 28),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey[600],
          elevation: 0,
          backgroundColor: Colors.white,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'HOME'),
            BottomNavigationBarItem(icon: Icon(Icons.receipt_long_rounded), label: 'PESANAN'),
            BottomNavigationBarItem(icon: Icon(Icons.forum_rounded), label: 'FORUM'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'PROFIL'),
          ],
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
              switch (index) {
                case 1:
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const OrdersPage()));
                  break;
                case 2:
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ForumPage()));
                  break;
                case 3:
                  final toggleTheme = Provider.of<ThemeProvider>(context, listen: false).toggleTheme;
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage(toggleTheme: toggleTheme)));
                  break;
              }
            });
          },
        ),
      ),
    );
  }

  Widget _locationSearchProfileBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.teal[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.location_on_rounded, color: Colors.teal, size: 24),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SetLocationPage())),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BelanjaTabPage())),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: const [
                    Icon(Icons.search_rounded, color: Colors.grey, size: 22),
                    SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        "Mau selamatkan produk apa hari ini?",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              final toggleTheme = Provider.of<ThemeProvider>(context, listen: false).toggleTheme;
              Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage(toggleTheme: toggleTheme)));
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const CircleAvatar(
                backgroundImage: AssetImage('assets/profile.png'),
                radius: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _enhancedCarouselSection() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentCarousel = index;
                });
              },
              itemCount: promoBanners.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.teal.withOpacity(0.1),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Image.asset(
                    promoBanners[index],
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ),
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: promoBanners.asMap().entries.map((entry) {
                return Container(
                  width: _currentCarousel == entry.key ? 24 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: _currentCarousel == entry.key
                        ? Colors.white
                        : Colors.white.withOpacity(0.5),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _enhancedCategoryMenu() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _enhancedCategoryItem("Bahan Pokok", Icons.restaurant_rounded, Colors.orange, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BelanjaPage()))),
          _enhancedCategoryItem("Snack", Icons.fastfood_rounded, Colors.purple, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SnackPage()))),
          _enhancedCategoryItem("Minum", Icons.local_drink_rounded, Colors.blue, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MinumanPage()))),
          _enhancedCategoryItem("Lainnya", Icons.category_rounded, Colors.green, () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LainnyaPage()))),
        ],
      ),
    );
  }

  Widget _enhancedCategoryItem(String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    color.withOpacity(0.8),
                    color.withOpacity(0.6),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(icon, size: 32, color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _enhancedBalanceVoucherSection() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ResQFoodPayPage())),
            child: _enhancedInfoCard(
              Icons.account_balance_wallet_rounded,
              'Rp 1.000.000',
              'ResQFood Pay',
              Colors.teal,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VoucherPage())),
            child: _enhancedInfoCard(
              Icons.card_giftcard_rounded,
              '5 Voucher',
              'Voucher',
              Colors.orange,
            ),
          ),
        ),
      ],
    );
  }

  Widget _enhancedInfoCard(IconData icon, String title, String subtitle, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(0.1),
            color.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 28, color: color),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _enhancedFilterSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Filter Makanan",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: _filterOptions.map((filter) {
              bool isSelected = _selectedFilter == filter;
              return Container(
                margin: const EdgeInsets.only(right: 12),
                child: FilterChip(
                  label: Text(
                    filter,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _selectedFilter = selected ? filter : _selectedFilter;
                    });
                  },
                  selectedColor: Colors.teal,
                  backgroundColor: Colors.teal.withOpacity(0.1),
                  checkmarkColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: isSelected ? Colors.teal : Colors.teal.withOpacity(0.3),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _enhancedRecommendationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Rekomendasi untuk kamu",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black87,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                "Lihat Semua",
                style: TextStyle(
                  color: Colors.teal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.75,
          ),
          itemCount: filteredFoodItems.length,
          itemBuilder: (context, index) {
            return _enhancedFoodCard(filteredFoodItems[index]);
          },
        ),
      ],
    );
  }

  Widget _enhancedFoodCard(FoodItem foodItem) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.grey[100]!,
                          Colors.grey[50]!,
                        ],
                      ),
                    ),
                    child: Image.asset(
                      'assets/${foodItem.name.toLowerCase().replaceAll(" ", "_")}.jpg',
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[100],
                          child: const Center(
                            child: Icon(
                              Icons.fastfood_rounded,
                              size: 40,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                        const SizedBox(width: 2),
                        Text(
                          "${foodItem.rating}",
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    foodItem.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      const Icon(Icons.location_on_rounded, color: Colors.grey, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        "${foodItem.distance} km",
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Rp ${foodItem.price.toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}