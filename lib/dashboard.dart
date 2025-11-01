import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController _namaBarangController = TextEditingController();
  final TextEditingController _stokController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, dynamic>> _barangList = [
    {"nama": "POS Printer", "stok": 10},
    {"nama": "Scanner Barcode", "stok": 7},
  ];

  List<Map<String, dynamic>> _filteredList = [];

  @override
  void initState() {
    super.initState();
    _filteredList = List.from(_barangList);
  }

  void _filterBarang(String query) {
    setState(() {
      _filteredList = _barangList
          .where((barang) =>
              barang['nama'].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _tambahBarang() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tambah Barang POS"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _namaBarangController,
              decoration: const InputDecoration(labelText: "Nama Barang POS"),
            ),
            TextField(
              controller: _stokController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Stok Barang"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (_namaBarangController.text.isNotEmpty &&
                  _stokController.text.isNotEmpty) {
                setState(() {
                  _barangList.add({
                    "nama": _namaBarangController.text,
                    "stok": int.tryParse(_stokController.text) ?? 0
                  });
                  _filteredList = List.from(_barangList);
                });
                _namaBarangController.clear();
                _stokController.clear();
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
            ),
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  void _hapusBarang(int index) {
    setState(() {
      _barangList.removeAt(index);
      _filteredList = List.from(_barangList);
    });
  }

  void _editBarang(int index) {
    _namaBarangController.text = _barangList[index]["nama"];
    _stokController.text = _barangList[index]["stok"].toString();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Barang POS"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _namaBarangController,
              decoration: const InputDecoration(labelText: "Nama Barang POS"),
            ),
            TextField(
              controller: _stokController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Stok Barang"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _barangList[index]["nama"] = _namaBarangController.text;
                _barangList[index]["stok"] =
                    int.tryParse(_stokController.text) ?? 0;
                _filteredList = List.from(_barangList);
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
            ),
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 4,
        title: Row(
          children: [
            const Icon(Icons.flutter_dash, color: Colors.white, size: 30),
            const SizedBox(width: 10),
            const Text(
              "Dashboard rizky-5e",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Pencarian
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterBarang,
              decoration: InputDecoration(
                hintText: "Cari nama barang POS...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none),
              ),
            ),
          ),

          // Daftar barang
          Expanded(
            child: ListView.builder(
              itemCount: _filteredList.length,
              itemBuilder: (context, index) {
                final barang = _filteredList[index];
                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2))
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              barang["nama"],
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Stok: ${barang["stok"]}",
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.orange),
                            onPressed: () => _editBarang(index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _hapusBarang(index),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Footer warna
          Container(
            height: 50,
            width: double.infinity,
            color: Colors.blueAccent,
            alignment: Alignment.center,
            child: const Text(
              "© 2025 rizky-5e | Dashboard POS",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),

      // Tombol tambah di pojok bawah
      floatingActionButton: FloatingActionButton(
        onPressed: _tambahBarang,
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
