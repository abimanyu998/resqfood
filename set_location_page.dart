import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SetLocationPage extends StatefulWidget {
  const SetLocationPage({Key? key}) : super(key: key);

  @override
  State<SetLocationPage> createState() => _SetLocationPageState();
}

class _SetLocationPageState extends State<SetLocationPage> {
  final TextEditingController _locationController = TextEditingController();
  String? _locationLabel;
  final List<String> _labelOptions = ['Rumah', 'Kantor', 'Sekolah', 'Lainnya'];

  List<Map<String, String>> _savedLocations = [];

  @override
  void initState() {
    super.initState();
    _loadSavedLocations();
  }

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _loadSavedLocations() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('saved_locations');
    if (jsonString != null) {
      final List<dynamic> decoded = jsonDecode(jsonString);
      _savedLocations =
          decoded.map((e) => Map<String, String>.from(e)).toList();
      setState(() {});
    }
  }

  Future<void> _saveLocation() async {
    if (_locationController.text.isEmpty) return;

    final newLocation = {
      'alamat': _locationController.text,
      'label': _locationLabel ?? 'Lainnya',
    };

    setState(() {
      _savedLocations.add(newLocation);
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_locations', jsonEncode(_savedLocations));

    _locationController.clear();
    _locationLabel = null;
  }

  Future<void> _deleteLocation(int index) async {
    setState(() {
      _savedLocations.removeAt(index);
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_locations', jsonEncode(_savedLocations));
  }

  @override
  Widget build(BuildContext context) {
    final isFilled = _locationController.text.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: Text("Atur Lokasi", style: GoogleFonts.poppins()),
        backgroundColor: Colors.teal.shade600,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Masukkan Lokasi",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _locationController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Contoh: Jl. Melati No. 10",
                prefixIcon: const Icon(Icons.location_on),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 20,
                ),
              ),
              style: GoogleFonts.poppins(),
            ),
            const SizedBox(height: 16),
            Text("Label Lokasi:", style: GoogleFonts.poppins(fontSize: 16)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              children:
                  _labelOptions.map((label) {
                    return ChoiceChip(
                      label: Text(label, style: GoogleFonts.poppins()),
                      selected: _locationLabel == label,
                      backgroundColor:
                          Colors.white, 
                      selectedColor:
                          Colors.teal.shade100,
                      onSelected: (_) {
                        setState(() {
                          _locationLabel = label;
                        });
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: Colors.grey.shade400),
                      ),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isFilled ? _saveLocation : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  "Simpan Lokasi",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              "Daftar Lokasi Tersimpan",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            if (_savedLocations.isEmpty)
              Text(
                "Belum ada lokasi tersimpan.",
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _savedLocations.length,
                itemBuilder: (context, index) {
                  final lokasi = _savedLocations[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(
                        lokasi['alamat'] ?? '',
                        style: GoogleFonts.poppins(),
                      ),
                      subtitle: Text(
                        "Label: ${lokasi['label']}",
                        style: GoogleFonts.poppins(fontSize: 13),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => _deleteLocation(index),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
