import 'package:material_ui/material_ui.dart';
import '../state/klien_state.dart';

class TambahPage extends StatefulWidget {
  const TambahPage({super.key});

  @override
  State<TambahPage> createState() => _TambahPageState();
}

class _TambahPageState extends State<TambahPage> {
  final nama = TextEditingController();

  @override
  void dispose() {
    nama.dispose();
    super.dispose();
  }

  void simpan() {
    final teks = nama.text.trim();

    if (teks.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama tidak boleh kosong')),
      );
      return;
    }

    klienState.tambah(teks);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Klien')),
      body: Column(
        children: [
          TextField(controller: nama),
          FilledButton(onPressed: simpan, child: const Text('Simpan')),
        ],
      ),
    );
  }
}
