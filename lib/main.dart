import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Demo GridView',
//       home: Scaffold(
// appBar: AppBar(
//   title: const Text('Demo GridView'),
//   backgroundColor: Colors.amber,
// ),

// body: GridView(
//   padding: const EdgeInsets.all(10),
//   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//     crossAxisCount: 2,
//     mainAxisSpacing: 10,
//     crossAxisSpacing: 10,
//   ),
//   scrollDirection: Axis.vertical,
//   physics: const NeverScrollableScrollPhysics(),
//   children: [
//     tile(
//       Colors.blueAccent.shade400,
//       'assets/icon/student.png',
//       'Kehadiran',
//     ),
//     tile(
//       Colors.greenAccent.shade400,
//       'assets/icon/timetable.png',
//       'Jadwal Kuliah',
//     ),
//     tile(
//       Colors.yellow.shade400,
//       'assets/icon/homeschooling.png',
//       'Tugas',
//     ),
//     tile(
//       Colors.redAccent.shade400,
//       'assets/icon/clipboard.png',
//       'Pengumuman',
//     ),
//     tile(Colors.purpleAccent.shade400, 'asset/icon/best.png', 'Nilai'),
//     tile(
//       Colors.tealAccent.shade400,
//       'assets/icon/pencil.png',
//       'Catatan',
//     ),
//   ],
// ),
// body: ListView(
//   padding: const EdgeInsets.all(8),
//   children: [
//     listTile(
//       Colors.blueAccent.shade400,
//       Colors.greenAccent.shade400,
//       'Kehadiran',
//       'Presensi kehadiran kuliah',
//       'assets/icon/student.png',
//     ),
//     listTile(
//       Colors.greenAccent.shade400,
//       Colors.blueAccent.shade400,
//       'Jadwal',
//       'Jadwal perkuliahan',
//       'assets/icon/timetable.png',
//     ),
//     listTile(
//       Colors.yellowAccent.shade400,
//       Colors.redAccent.shade400,
//       'Tugas',
//       'Tugas perkuliahan di luar kelas',
//       'assets/icon/homeschooling.png',
//     ),
//     listTile(
//       Colors.redAccent.shade400,
//       Colors.amberAccent.shade400,
//       'Pengumuman',
//       'Informasi terkait perkuliahan',
//       'assets/icon/clipboard.png',
//     ),
//     listTile(
//       Colors.purpleAccent.shade400,
//       Colors.tealAccent.shade400,
//       'Nilai',
//       'Nilai ujian dan tugas',
//       'assets/icon/best.png',
//     ),
//     listTile(
//       Colors.tealAccent.shade400,
//       Colors.purpleAccent.shade400,
//       'Catatan',
//       'Pengingat kegiatan perkuliahan',
//       'assets/icon/pencil.png',
//     ),
//   ],
// ),

//       ),
//     );
//   }
// }

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo GridView.builder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Demo GridView.builder'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // List untuk menyimpan data berita
  List dataBerita = [];

  @override
  void initState() {
    super.initState();
    _ambilData();
  }

  // Method request data API
  Future _ambilData() async {
    try {
      final response = await http.get(
        Uri.parse('https://www.freetogame.com/api/games'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          dataBerita = data.take(20).toList();
        });
      } else {
        throw Exception('Gagal load data');
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.amber),
      // body: Padding(
      //   padding: EdgeInsets.all(8),
      // child: GridView.builder(
      //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      //     childAspectRatio: 1.25,
      //     crossAxisCount: 2,
      //     mainAxisSpacing: 10,
      //     crossAxisSpacing: 10,
      //   ),
      //   itemCount: dataBerita.length,
      //   itemBuilder: (context, index) {
      //     return ClipRRect(
      //       borderRadius: BorderRadius.circular(15),
      //       child: GridTile(
      //         footer: SizedBox(
      //           height: 65,
      //           child: GridTileBar(
      //             backgroundColor: Colors.black26.withAlpha(175),
      //             title: Text(
      //               dataBerita[index]['title'] ?? 'Tanpa judul',
      //               maxLines: 3,
      //               overflow: TextOverflow.ellipsis,
      //             ),
      //           ),
      //         ),
      //         child: Image(
      //           image: NetworkImage(
      //             dataBerita[index]['image'] ??
      //                 'http://cdn.pixabay.com/photo/2018/03/17/20/51/white-buildings-3235135_340.jpg',
      //           ),
      //           fit: BoxFit.cover,
      //         ),
      //       ),
      //     );
      //   },
      // ),
      // child:  ListView.builder(
      //   itemCount: dataBerita.length,
      //   itemBuilder: (context, index) {
      //     return Padding(
      //       padding: const EdgeInsets.all(8),
      //       child: Container(
      //         decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(10),
      //           border: Border.all(
      //             color: Theme.of(context).colorScheme.inversePrimary,
      //             width: 1,
      //           ),
      //         ),
      //         padding: const EdgeInsets.symmetric(vertical: 4),
      //         child: ListTile(
      //           title: Text(
      //             dataBerita[index]['title'] ?? "Tidak ada judul",
      //             maxLines: 3,
      //             overflow: TextOverflow.ellipsis,
      //             style: const TextStyle(
      //               fontSize: 20,
      //               fontWeight: FontWeight.bold,
      //             ),
      //           ),
      //           subtitle: Text(
      //             dataBerita[index]['published_at'] ?? "Tidak ada data",
      //             maxLines: 1,
      //             style: const TextStyle(fontSize: 16),
      //           ),
      //           leading: Image.network(
      //             dataBerita[index]['image'] ??
      //                 'http://cdn.pixabay.com/photo/2018/03/17/20/51/white-buildings-3235135_340.jpg',
      //             fit: BoxFit.cover,
      //             width: 100,
      //           ),
      //         ),
      //       ),
      //     );
      //   },
      // ),
      body: ListView.builder(
        itemCount: dataBerita.length, // dataBerita akan diganti jadi dataGame
        itemBuilder: (context, index) {
          return _listItem(
            dataBerita[index]['thumbnail'] ?? 'https://via.placeholder.com/150',
            dataBerita[index]['title'] ?? 'Tidak ada judul',
            dataBerita[index]['genre'] ?? 'Tidak ada genre',
            dataBerita[index]['release_date'] ?? 'Tidak ada tanggal',
          );
        },
      ),
    );
  }
}

ClipRRect tile(Color warnaKotak, String gambar, String judul) {
  return ClipRRect(
    borderRadius: BorderRadiusGeometry.circular(10),
    child: Container(
      color: warnaKotak,
      child: GridTile(
        footer: SizedBox(
          height: 45,
          child: GridTileBar(
            backgroundColor: Colors.black38,
            title: Text(
              judul,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        child: Image.asset(gambar, scale: 4),
      ),
    ),
  );
}

Container listTile(
  Color warna,
  Color warnaAvatar,
  String judul,
  String subjudul,
  String gambar,
) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: ListTile(
      tileColor: warna,
      title: Text(
        judul,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(subjudul, style: const TextStyle(fontSize: 16)),
      leading: CircleAvatar(
        radius: 30,
        backgroundColor: warnaAvatar,
        child: Image.asset(gambar, width: 35, height: 35),
      ),
      trailing: Icon(Icons.star, color: Colors.orangeAccent.shade400),
    ),
  );
}

Container _tombolBaca() {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
    decoration: BoxDecoration(
      color: Colors.orange,
      borderRadius: BorderRadius.circular(15),
    ),
    child: const Text('Baca Info', style: TextStyle(color: Colors.white)),
  );
}

Container _listItem(String url, String judul, String genre, String rilis) {
  return Container(
    padding: const EdgeInsets.all(15),
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: Image.network(url, width: 70, height: 70, fit: BoxFit.cover),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                judul,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(genre, style: const TextStyle(color: Colors.grey)),
                      const SizedBox(height: 2),
                      Text(rilis, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  _tombolBaca(),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
