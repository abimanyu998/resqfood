import 'package:flutter/material.dart';

class PrivasiPage extends StatelessWidget {
  const PrivasiPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isPrivate = false;

    return Scaffold(
      appBar: AppBar(title: const Text("Pengaturan Privasi")),
      body: StatefulBuilder(
        builder: (context, setState) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SwitchListTile(
              title: const Text("Akun Privat"),
              subtitle: const Text("Hanya pengikut yang dapat melihat profil Anda"),
              value: isPrivate,
              onChanged: (value) {
                setState(() => isPrivate = value);
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Pengaturan privasi disimpan")),
                );
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}
