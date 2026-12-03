import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Mahasiswa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controller untuk membaca dan menghapus teks pada TextField
  final TextEditingController _namaController = TextEditingController();

  // List untuk menyimpan nama mahasiswa
  final List<String> _daftarMahasiswa = [];

  void _tambahMahasiswa() {
    // trim() membuang spasi di awal dan akhir teks
    final String nama = _namaController.text.trim();

    // Validasi: input tidak boleh kosong
    if (nama.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama mahasiswa tidak boleh kosong')),
      );
      return;
    }

    // setState() membuat tampilan diperbarui
    setState(() {
      _daftarMahasiswa.add(nama);
    });

    // Kosongkan kolom input
    _namaController.clear();
  }

  @override
  void dispose() {
    // Bebaskan memori yang dipakai controller
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Mahasiswa'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Kolom input nama
              TextField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Mahasiswa',
                  hintText: 'Masukkan nama mahasiswa',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _tambahMahasiswa(),
              ),
              const SizedBox(height: 12),

              // Tombol tambah
              ElevatedButton(
                onPressed: _tambahMahasiswa,
                child: const Text('Tambah'),
              ),
              const SizedBox(height: 16),

              // Daftar mahasiswa
              Expanded(
                child: _daftarMahasiswa.isEmpty
                    ? const Center(child: Text('Belum ada data mahasiswa'))
                    : ListView.builder(
                  itemCount: _daftarMahasiswa.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text('${index + 1}'),
                        ),
                        title: Text(_daftarMahasiswa[index]),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
