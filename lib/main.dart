import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  final List<Map<String, String>> books = [
    {
      'title': 'Analisis Efektivitas Layanan Fisioterapi Dalam Pelayanan Homecare',
      'author': 'Martua Jaya Panggabean',
      'description': 'Layanan fisioterapi homecare efektif dalam meningkatkan kondisi pasien, namun perbaikan diperlukan dalam manajemen waktu, ketepatan kunjungan, dan fleksibilitas jadwal untuk meningkatkan kepuasan pasien',
      'pdf': 'assets/pdf/buku1.pdf'
    },
    {
      'title': 'Peran Telemedicine dalam Meningkatkan Akses Layanan Kesehatan di Era Globalisasi',
      'author': 'Hasan Basri*',
      'description': 'Telemedicine merupakan inovasi layanan kesehatan berbasis teknologi yang memiliki peran strategis dalam meningkatkan akses layanan kesehatan di era globalisasi. Hasil kajian literatur menunjukkan bahwa telemedicine mampu memperluas jangkauan pelayanan kesehatan, mempercepat proses diagnosis, meningkatkan efisiensi biaya, serta mendukung pemerataan layanan di wilayah terpencil dan kepulauan. ',
      'pdf': 'assets/pdf/buku2.pdf'
    },
    {
      'title': 'Askes Layanan Kesehatan dalam Genggaman dengan Mobile JKN ',
      'author': 'Diane Rineke Kaunang',
      'description': ' Aplikasi JKN Mobile merupakan inovasi digital yang dirancang untuk memfasilitasi akses layanan kesehatan, namun penggunaannya masih minim karena rendahnya literasi digital masyarakat. Edukasi merupakan kunci untuk meningkatkan pemanfaatan aplikasi. Upaya ini krusial untuk mendukung akses layanan kesehatan yang merata dan inklusif.',
      'pdf': 'assets/pdf/buku3.pdf'
    },
    {
      'title': 'Studi Literatur: Penggunaan Aplikasi Halodoc Dalam Meningkatkan Kualitas Pemeriksaan Kesehatan di Indonesia ',
      'author': 'Fairuz Zahra',
      'description': 'Perkembangan teknologi digital telah membawa transformasi signifikan dalam pelayanan kesehatan, khususnya di Indonesia. Salah satu inovasi yang menarik perhatian adalah aplikasi Halodoc, yang menyediakan layanan konsultasi kesehatan daring, pembelian obat, serta pemeriksaan laboratorium secara praktis. Studi ini bertujuan untuk menganalisis literatur terkait penggunaan aplikasi Halodoc dalam meningkatkan derajat pemeriksaan kesehatan di Indonesia. ',
      'pdf': 'assets/pdf/buku4.pdf'
    },
    {
      'title': 'EKSPLORASI ASUHAN KEPERAWATAN KELUARGA DI RUMAH (HOME CARE) DI PUSKESMAS SUDIANG RAYA',
      'author': 'Erna kadrianti',
      'description': 'Penelitian ini bertujuan Eksplorasi Asuhan Keperawatan Keluarga Melalui Kujungan Rumah (Home Care) di Puskesmas Sudiang Raya, dengan fokus utama kebijakan, tujuan, kompetensi yang dimiliki pelaksana, proses pelaksanaaan, monitoring evaluasi terhadap pelaksanaan asuhan keperawatan keluarga melalui kunjungan rumah' ,
      'pdf': 'assets/pdf/buku5.pdf'
    },
    {
      'title': 'Transformasi Layanan Kesehatan Melalui Telemedicine dan Telehealth: Tantangan, Peluang, dan Pendekatan Berpusat pada Pasien ',
      'author': 'Siti Nurhaliza',
      'description': 'Sebuah studi tentang sentimen konsumen mengidentifikasi tantangan kualitas layanan dan akses terbatas, namun juga manfaat seperti kenyamanan dan penghematan biaya.',
      'pdf': 'assets/pdf/buku6.pdf'
    },
    {
      'title': 'Implementasi Telemedicine dan Implikasinya terhadap Akses serta Kualitas Pelayanan Kesehatan di Komunitas Pedesaan: Mini Review',
      'author': 'Syahril Syamsuddin',
      'description': ' penelitian menunjukkan bahwa telemedicine dapat secara signifikan memperluas akses dan meningkatkan kualitas layanan kesehatan di daerah pedesaan. Meskipun terdapat tantangan seperti ketidakmerataan infrastruktur dan rendahnya tingkat kepercayaan pasien terhadap teknologi',
      'pdf': 'assets/pdf/buku7.pdf'
    },
    {
      'title': 'APLIKASI PERAWATAN KESEHATAN YANG DIGUNAKAN UNTUK PERAWATAN TOTAL DI RUMAH: TINJAUAN PUSTAKA ',
      'author': 'F X Bobby Tyas Prastyanto',
      'description': 'Aplikasi perawatan kesehatan yang dapat digunakan untuk perawatan total di rumah telah menjadi topik yang semakin relevan dan mendesak.',
      'pdf': 'assets/pdf/buku8.pdf'
    },
    {
      'title': 'PERAN TEKNOLOGI TELEHEALTH DALAM PENINGKATAN EFEKTIVITAS LAYANAN HOME CARE: ',
      'author': 'Dara Putri Handayani ',
      'description': 'erkembangan teknologi informasi telah membawa perubahan signifikan dalam pelayanan keperawatan, terutama pada layanan homecare. ',
      'pdf': 'assets/pdf/buku9.pdf'
    },
    {
      'title': 'IMPLEMENTASI TELEMEDISIN DALAM AKSESIBILITAS DAN KUALITAS LAYANAN KESEHATAN DI ASEAN: KAJIAN LITERATUR SISTEMATIS ',
      'author': 'Muhammad Azhar',
      'description': 'Telemedisin merupakan inovasi revolusioner yang telah memberikan dampak signifikan dalam meningkatkan aksesibilitas dan kualitas pelayanan kesehatan di berbagai negara di kawasan ASEAN.',
      'pdf': 'assets/pdf/buku10.pdf'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    pdfPath: books[index]['pdf']!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String pdfPath;

  BookDetailScreen({
    required this.title,
    required this.author,
    required this.description,
    required this.pdfPath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Author: $author',
                style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            SizedBox(height: 12),
            Text('Description:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(description),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ReadingBookFile(assetPath: pdfPath),
                  ),
                );
              },
              child: Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatefulWidget {
  final String assetPath;

  ReadingBookFile({required this.assetPath});

  @override
  State<ReadingBookFile> createState() => _ReadingBookFileState();
}

class _ReadingBookFileState extends State<ReadingBookFile> {
  String? localPath;

  @override
  void initState() {
    super.initState();
    loadPdf();
  }

  Future<void> loadPdf() async {
    final data = await rootBundle.load(widget.assetPath);
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/temp.pdf');

    await file.writeAsBytes(data.buffer.asUint8List());

    setState(() {
      localPath = file.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Read Book')),
      body: localPath == null
          ? Center(child: CircularProgressIndicator())
          : PDFView(filePath: localPath!),
    );
  }
}