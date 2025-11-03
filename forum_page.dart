import 'package:flutter/material.dart';

class ForumPage extends StatefulWidget {
  const ForumPage({Key? key}) : super(key: key);

  @override
  State<ForumPage> createState() => _ForumPageState();
}

class _ForumPageState extends State<ForumPage> {
  final List<Map<String, String>> _discussions = [
    {"title": "Kamu Makan Apa Hari Ini?", "user": "Arman"},
    {"title": "Apakah Kamu Menyukai Produk Saya?", "user": "Celvin"},
    {"title": "Info Tukang Sate?", "user": "Abi"},
    {"title": "Info Tukang Nasi Goreng?", "user": "Nanda"},
    {"title": "Saya Lagi Olahraga", "user": "Nyoto"},
  ];

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _userController = TextEditingController();

  void _addDiscussion(String title, String user) {
    setState(() {
      _discussions.add({"title": title, "user": user});
    });
  }

  void _showAddDiscussionDialog() {
    _titleController.clear();
    _userController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tambah Diskusi Baru"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Judul Diskusi"),
            ),
            TextField(
              controller: _userController,
              decoration: const InputDecoration(labelText: "Nama Pengguna"),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.of(context).pop(),
          ),
          ElevatedButton(
            onPressed: () {
              final title = _titleController.text.trim();
              final user = _userController.text.trim();
              if (title.isNotEmpty && user.isNotEmpty) {
                _addDiscussion(title, user);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Diskusi "$title" berhasil ditambahkan!'),
                    backgroundColor: Colors.teal,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            child: const Text("Tambah"),
          ),
        ],
      ),
    );
  }

  void _deleteDiscussion(int index) {
    final discussion = _discussions[index];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Diskusi"),
        content: Text('Apakah Anda yakin ingin menghapus diskusi "${discussion["title"]}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _discussions.removeAt(index);
              });
              Navigator.of(context).pop();
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Diskusi "${discussion["title"]}" berhasil dihapus!'),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showDiscussionDetail(String title, String user, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Dibuat oleh: $user", style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            const Text("Diskusi ini tersedia untuk semua pengguna. Anda dapat bergabung atau keluar dari diskusi ini."),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.people, color: Colors.teal, size: 20),
                const SizedBox(width: 8),
                Text("${(index + 5)} peserta", style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Tutup"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Anda telah bergabung dengan diskusi "$title"!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            child: const Text("Bergabung", style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Anda telah keluar dari diskusi "$title"!'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: const Text("Keluar", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Forum",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        backgroundColor: Colors.teal,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Info Forum"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Total diskusi: ${_discussions.length}"),
                      const SizedBox(height: 8),
                      const Text("• Tap diskusi untuk melihat detail"),
                      const Text("• Tahan diskusi untuk menghapus"),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text("OK"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.forum, color: Colors.teal, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Discussions",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Colors.teal,
                          ),
                        ),
                        Text(
                          "${_discussions.length} diskusi aktif",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _discussions.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.forum_outlined, size: 80, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            "Belum ada diskusi",
                            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Tap tombol + untuk membuat diskusi baru",
                            style: TextStyle(color: Colors.grey[500]),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _discussions.length,
                      itemBuilder: (context, index) {
                        final item = _discussions[index];
                        return _discussionCard(item["title"]!, item["user"]!, index);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDiscussionDialog,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_rounded), label: 'PESANAN'),
          BottomNavigationBarItem(icon: Icon(Icons.forum), label: 'FORUM'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'PROFIL'),
        ],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, '/homepage');
          } else if (index == 1) {
            Navigator.pushNamed(context, '/order');
          } else if (index == 2) {
            // Halaman sekarang
          } else if (index == 3) {
            Navigator.pushNamed(context, '/profile');
          }
        },
      ),
    );
  }

  Widget _discussionCard(String title, String user, int index) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: Colors.teal.withOpacity(0.1),
          child: Text(
            user[0].toUpperCase(),
            style: const TextStyle(
              color: Colors.teal,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              "Posted by $user",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.people, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  "${index + 5} peserta",
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert, color: Colors.teal),
          onSelected: (value) {
            if (value == 'detail') {
              _showDiscussionDetail(title, user, index);
            } else if (value == 'delete') {
              _deleteDiscussion(index);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'detail',
              child: Row(
                children: [
                  Icon(Icons.visibility, color: Colors.teal),
                  SizedBox(width: 8),
                  Text('Lihat Detail'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Hapus Diskusi'),
                ],
              ),
            ),
          ],
        ),
        onTap: () {
          _showDiscussionDetail(title, user, index);
        },
        onLongPress: () {
          _deleteDiscussion(index);
        },
      ),
    );
  }
}