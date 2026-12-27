import 'package:material_ui/material_ui.dart';
import '../services/api_service.dart';

class KlienApiPage extends StatefulWidget {
  const KlienApiPage({super.key});

  @override
  State<KlienApiPage> createState() => _KlienApiPageState();
}

class _KlienApiPageState extends State<KlienApiPage> {
  List<dynamic> klien = [];
  bool memuat = true;
  String? error;

  @override
  void initState() {
    super.initState();
    muat();
  }

  Future<void> muat() async {
    setState(() {
      memuat = true;
      error = null;
    });
    try {
      klien = await ambilKlien();
    } catch (e) {
      debugPrint('$e');
      error = 'Gagal memuat data. Periksa server, lalu coba lagi.';
    }
    if (mounted) setState(() => memuat = false);
  }

  Widget isi() {
    if (memuat) return const Center(child: CircularProgressIndicator());
    if (error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error!),
            FilledButton(onPressed: muat, child: const Text('Coba lagi')),
          ],
        ),
      );
    }
    if (klien.isEmpty) return const Center(child: Text('Belum ada klien'));
    return ListView(
      children: [
        for (final k in klien)
          ListTile(
            title: Text(k['nama']),
            onTap: () async {
              final nama = await tanyaNama(k['nama']);
              if (nama != null && nama.isNotEmpty) {
                await aksi(() => ubahKlien('${k['id']}', nama));
              }
            },
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => aksi(() => hapusKlien('${k['id']}')),
            ),
          ),
      ],
    );
  }

  Future<void> aksi(Future<void> Function() kerja) async {
    try {
      await kerja();
      await muat();
    } catch (e) {
      debugPrint('$e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Gagal. Periksa server, lalu coba lagi.')));
    }
  }

  Future<String?> tanyaNama([String awal = '']) {
    var teks = awal;
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nama klien'),
        content: TextFormField(initialValue: awal, onChanged: (v) => teks = v),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, teks.trim()),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Klien dari Server')),
      body: isi(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final nama = await tanyaNama();
          if (nama != null && nama.isNotEmpty) {
            await aksi(() => tambahKlien(nama));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
