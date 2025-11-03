import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback toggleTheme;
  const ProfilePage({Key? key, required this.toggleTheme}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? _userName;
  String? _userEmail;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('name') ?? 'User';
      _userEmail = prefs.getString('email') ?? 'user@example.com';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Akun Saya",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.toggleTheme,

          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("3 notifikasi baru")),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          _buildUserCard(context),
          const SizedBox(height: 20),

          _buildStatsSection(),
          const SizedBox(height: 24),

          _buildQuickActions(context),
          const SizedBox(height: 24),

          const Text(
            "Pengaturan Akun",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 12),
          _buildSettingItem(context, Icons.lock, "Ubah Password", () {
            Navigator.pushNamed(context, '/ubah-password');
          }),
          _buildSettingItem(context, Icons.privacy_tip, "Privasi", () {
            Navigator.pushNamed(context, '/privasi');
          }),

          const SizedBox(height: 20),
          const Text(
            "Pengaturan Aplikasi",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 12),
          _buildSettingItem(context, Icons.language, "Bahasa", () {
            _showLanguageDialog(context);
          }),
          _buildSettingItem(context, Icons.notifications, "Notifikasi", () {
            _showNotificationSettings(context);
          }),
          _buildSettingItem(context, Icons.palette, "Tema", () {
            _showThemeDialog(context);
          }),
          _buildSettingItem(context, Icons.location_on, "Lokasi", () {
            _showLocationDialog(context);
          }),

          const SizedBox(height: 20),
          const Text(
            "Bantuan & Dukungan",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 12),
          _buildSettingItem(context, Icons.help_outline, "Pusat Bantuan", () {
            _showHelpCenter(context);
          }),
          _buildSettingItem(
            context,
            Icons.support_agent,
            "Hubungi Support",
            () {
              _showSupportDialog(context);
            },
          ),
          _buildSettingItem(context, Icons.star_rate, "Beri Rating", () {
            _showRatingDialog(context);
          }),
          _buildSettingItem(
            context,
            Icons.info_outline,
            "Tentang Aplikasi",
            () {
              _showAboutDialog(context);
            },
          ),

          const SizedBox(height: 20),
          const Text(
            "Akun",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 12),
          _buildSettingItem(context, Icons.backup, "Backup Data", () {
            _showBackupDialog(context);
          }),
          _buildSettingItem(context, Icons.security, "Keamanan", () {
            _showSecuritySettings(context);
          }),
          _buildSettingItem(context, Icons.delete_forever, "Hapus Akun", () {
            _showDeleteAccountDialog(context);
          }),

          const SizedBox(height: 24),
          _buildSettingItem(context, Icons.logout, "Keluar", () {
            showDialog(
              context: context,
              builder:
                  (context) => AlertDialog(
                    title: const Text("Konfirmasi Logout"),
                    content: const Text("Apakah Anda yakin ingin keluar?"),
                    actions: [
                      TextButton(
                        child: const Text("Batal"),
                        onPressed: () => Navigator.pop(context),
                      ),
                      TextButton(
                        child: const Text(
                          "Logout",
                          style: TextStyle(color: Colors.red),
                        ),
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/',
                            (_) => false,
                          );
                        },
                      ),
                    ],
                  ),
            );
          }),

          const SizedBox(height: 30),
          Center(
            child: Column(
              children: [
                Text(
                  "ResQFood v1.0.0",
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  "© 2024 ResQFood. All rights reserved.",
                  style: TextStyle(color: Colors.grey[500], fontSize: 10),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_rounded),
            label: 'PESANAN',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.forum), label: 'FORUM'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'PROFIL'),
        ],
        onTap: (index) {
          if (index == 0) Navigator.pushNamed(context, '/homepage');
          if (index == 1) Navigator.pushNamed(context, '/order');
          if (index == 2) Navigator.pushNamed(context, '/forum');
        },
      ),
    );
  }

  Widget _buildUserCard(BuildContext context) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.teal.withOpacity(0.1), Colors.white],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.teal,
                        child: Icon(
                          Icons.person,
                          size: 35,
                          color: Colors.white,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.check,
                            size: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _userEmail ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          _userName != null
                              ? '@${_userName!.replaceAll(' ', '')}'
                              : '@User',
                          style: const TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "VIP Member",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.teal),
                    onPressed: () {
                      _showEditProfileDialog(context);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildProfileStat("Poin", "1,250"),
                  _buildProfileStat("Level", "Gold"),
                  _buildProfileStat("Pesanan", "47"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildStatsSection() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            "Total Pengeluaran",
            "Rp 1.250.000",
            Icons.account_balance_wallet,
            Colors.green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            "Produk Tersimpan",
            "32",
            Icons.eco,
            Colors.blue,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 24),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.trending_up, size: 16, color: color),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Aksi Cepat",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildQuickActionCard("Riwayat", Icons.history, () {
                _showOrderHistory(context);
              }),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildQuickActionCard("Voucher", Icons.card_giftcard, () {
                _showVoucherList(context);
              }),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildQuickActionCard("Favorit", Icons.favorite, () {
                _showFavoritesList(context);
              }),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionCard(
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: Colors.teal, size: 28),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.teal, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Edit Profile"),
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(decoration: InputDecoration(labelText: "Nama")),
                TextField(decoration: InputDecoration(labelText: "Email")),
                TextField(
                  decoration: InputDecoration(labelText: "No. Telepon"),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Batal"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Simpan"),
              ),
            ],
          ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Pilih Bahasa"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: const Text("🇮🇩 Bahasa Indonesia"),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  title: const Text("🇺🇸 English"),
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
    );
  }

  void _showNotificationSettings(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Pengaturan Notifikasi"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CheckboxListTile(
                  value: true,
                  onChanged: (value) {},
                  title: const Text("Pesanan Baru"),
                ),
                CheckboxListTile(
                  value: false,
                  onChanged: (value) {},
                  title: const Text("Promo & Diskon"),
                ),
                CheckboxListTile(
                  value: true,
                  onChanged: (value) {},
                  title: const Text("Update Status"),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Tutup"),
              ),
            ],
          ),
    );
  }

  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Pilih Tema"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: const Text("☀️ Terang"),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  title: const Text("🌙 Gelap"),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  title: const Text("🔄 Otomatis"),
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
    );
  }

  void _showLocationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Pengaturan Lokasi"),
            content: const Text(
              "Jakarta Selatan, DKI Jakarta\n\nIzinkan aplikasi mengakses lokasi untuk pengalaman yang lebih baik.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Batal"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Ubah Lokasi"),
              ),
            ],
          ),
    );
  }

  void _showHelpCenter(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Pusat Bantuan"),
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("📞 Customer Service: 0800-1234-5678"),
                SizedBox(height: 8),
                Text("💬 WhatsApp: +62 812-3456-7890"),
                SizedBox(height: 8),
                Text("📧 Email: support@resqfood.com"),
                SizedBox(height: 8),
                Text("🕒 Senin - Jumat: 08:00 - 17:00"),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Tutup"),
              ),
            ],
          ),
    );
  }

  void _showSupportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Hubungi Support"),
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(decoration: InputDecoration(labelText: "Subjek")),
                TextField(
                  decoration: InputDecoration(labelText: "Pesan"),
                  maxLines: 3,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Batal"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Kirim"),
              ),
            ],
          ),
    );
  }

  void _showRatingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Beri Rating"),
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Bagaimana pengalaman Anda menggunakan ResQFood?"),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 32),
                    Icon(Icons.star, color: Colors.amber, size: 32),
                    Icon(Icons.star, color: Colors.amber, size: 32),
                    Icon(Icons.star, color: Colors.amber, size: 32),
                    Icon(Icons.star_border, color: Colors.grey, size: 32),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Nanti"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Kirim Rating"),
              ),
            ],
          ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Tentang ResQFood"),
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("ResQFood v1.0.0"),
                SizedBox(height: 8),
                Text(
                  "Aplikasi untuk mengurangi food waste dan membantu lingkungan.",
                ),
                SizedBox(height: 16),
                Text("Dikembangkan oleh ResQFood Team"),
                Text("© 2024 ResQFood. All rights reserved."),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Tutup"),
              ),
            ],
          ),
    );
  }

  void _showBackupDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Backup Data"),
            content: const Text(
              "Backup data Anda ke cloud untuk keamanan. Terakhir backup: 2 hari yang lalu.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Batal"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Backup Sekarang"),
              ),
            ],
          ),
    );
  }

  void _showSecuritySettings(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text("Pengaturan Keamanan"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CheckboxListTile(
                  value: true,
                  onChanged: (value) {},
                  title: const Text("2FA Authentication"),
                ),
                CheckboxListTile(
                  value: false,
                  onChanged: (value) {},
                  title: const Text("Biometric Login"),
                ),
                CheckboxListTile(
                  value: true,
                  onChanged: (value) {},
                  title: const Text("Auto Logout"),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Tutup"),
              ),
            ],
          ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text(
              "Hapus Akun",
              style: TextStyle(color: Colors.red),
            ),
            content: const Text(
              "⚠️ Tindakan ini tidak dapat dibatalkan. Semua data Anda akan dihapus permanen.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Batal"),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text(
                  "Hapus Akun",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );
  }

  void _showOrderHistory(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Menampilkan riwayat pesanan...")),
    );
  }

  void _showVoucherList(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Anda memiliki 5 voucher aktif")),
    );
  }

  void _showFavoritesList(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("23 produk dalam daftar favorit")),
    );
  }
}
