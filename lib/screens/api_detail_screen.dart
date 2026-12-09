import 'package:flutter/material.dart';

class ApiDetailScreen extends StatelessWidget {
  final Map<String, dynamic> item;

  const ApiDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Biar aman, kalau API-nya products atau posts, tetap kebaca!
    final id = item['id']?.toString() ?? '-';
    final title = item['title']?.toString() ?? 'Tanpa Judul';
    final desc = item['description']?.toString() ??
        item['body']?.toString() ??
        'Tidak ada deskripsi';
    final price = item['price']?.toString();
    final thumbnail = item['thumbnail']?.toString() ??
        item['image']?.toString() ??
        '';
    final category = item['category']?.toString();

    return Scaffold(
      // INI YANG BENERIN TRANSPARAN TADI! WAJIB ADA!
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Detail #$id'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== ANIMASI 2: HERO - Pasangan dari List =====
            // Tag HARUS SAMA kayak di List: 'produk-id'
            Hero(
              tag: 'produk-$id',
              child: thumbnail.isNotEmpty
                  ? Image.network(
                      thumbnail,
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                      errorBuilder: (c, e, s) => Container(
                        height: 200,
                        color: Colors.blue.shade100,
                        child: Icon(Icons.image,
                            size: 80, color: Colors.blue),
                      ),
                    )
                  : Container(
                      width: double.infinity,
                      height: 200,
                      color: Colors.blue.shade100,
                      child: Icon(Icons.article,
                          size: 80, color: Colors.blue),
                    ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  if (price != null)
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Rp $price',
                        style: TextStyle(
                          color: Colors.green.shade800,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  if (category != null) ...[
                    SizedBox(height: 8),
                    Text('Kategori: $category',
                        style: TextStyle(color: Colors.grey)),
                  ],
                  SizedBox(height: 8),
                  Text('ID: $id',
                      style: TextStyle(color: Colors.grey)),
                  Text('Ahmad Aziz - 2411500006',
                      style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 16),
                  Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    desc,
                    style: TextStyle(fontSize: 15, height: 1.5),
                  ),
                  SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.all(14),
                      ),
                      child: Text('Kembali ke List'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}