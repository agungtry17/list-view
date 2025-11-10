import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Mahasiswa',
      home: MahasiswaPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MahasiswaPage extends StatelessWidget {
  // Data Mahasiswa
  final List<Map<String, String>> mahasiswa = [
    {"nama": "Agung", "NPM": "23670107"},
    {"nama": "Tata", "NPM": "23670091"},
    {"nama": "Bagas", "NPM": "23670068"},
    {"nama": "Dhani", "NPM": "23670151"},
    {"nama": "Catur", "NPM": "236700136"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Mahasiswa"),
      ),
      body: ListView.builder(
        itemCount: mahasiswa.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(mahasiswa[index]["nama"]![0]),
            ),
            title: Text(mahasiswa[index]["nama"]!),
            subtitle: Text("NPM: ${mahasiswa[index]["NPM"]}"),
          );
        },
      ),
    );
  }
}
