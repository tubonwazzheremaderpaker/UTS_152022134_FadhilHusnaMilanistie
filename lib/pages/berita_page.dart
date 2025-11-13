import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uts_pemob/models/news.dart';

class BeritaPage extends StatelessWidget {
  const BeritaPage({super.key});

  final List<News> newsList = const [
    News(
      imageUrl: 'https://picsum.photos/seed/picsum/400/200',
      title: 'Flutter 3.19 Dirilis dengan Fitur AI dan Peningkatan Performa',
      excerpt: 'Rilis terbaru Flutter membawa integrasi Gemini, pembaruan Impeller, dan banyak lagi untuk membangun aplikasi cross-platform yang lebih cepat dan lebih cerdas.',
      date: '28 Mei 2024',
    ),
    News(
      imageUrl: 'https://picsum.photos/seed/developer/400/200',
      title: 'Tips Produktivitas untuk Pengembang Perangkat Lunak di 2024',
      excerpt: 'Temukan cara untuk tetap fokus, mengelola waktu Anda secara efektif, dan menggunakan alat yang tepat untuk meningkatkan alur kerja pengembangan Anda.',
      date: '27 Mei 2024',
    ),
    News(
      imageUrl: 'https://picsum.photos/seed/gadget/400/200',
      title: 'Gawai Terbaru yang Wajib Dimiliki Tahun Ini',
      excerpt: 'Dari smartphone lipat hingga kacamata AR, berikut adalah gawai paling inovatif yang akan membentuk masa depan teknologi konsumen.',
      date: '26 Mei 2024',
    ),
    News(
      imageUrl: 'https://picsum.photos/seed/space/400/200',
      title: 'Misi Antariksa Baru Menemukan Potensi Kehidupan di Mars',
      excerpt: 'Data terbaru dari rover Perseverance menunjukkan adanya molekul organik di kawah Jezero, memicu perdebatan baru tentang kemungkinan adanya kehidupan di Planet Merah.',
      date: '25 Mei 2024',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Portal Berita', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.purple.shade900,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          return _buildNewsTile(newsList[index]);
        },
      ),
    );
  }
}

Widget _buildNewsTile(News news) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Card(
      color: Colors.grey.shade900.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      shadowColor: Colors.purple.withOpacity(0.4),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(news.imageUrl, fit: BoxFit.cover, height: 200, width: double.infinity),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  news.title,
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  news.excerpt,
                  style: GoogleFonts.poppins(color: Colors.grey.shade400),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.calendar_today, color: Colors.purple.shade300, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      news.date,
                      style: GoogleFonts.poppins(color: Colors.purple.shade300, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
