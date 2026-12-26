import 'package:material_ui/material_ui.dart';

import '../state/klien_state.dart';
import 'tambah_page.dart';

class DaftarPage extends StatelessWidget {
  const DaftarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Klien')),
      body: ListenableBuilder(
        listenable: klienState,
        builder: (context, _) {
          if (klienState.klien.isEmpty) {
            return const Center(child: Text('Saat ini client masih kosong'));
          }
          return ListView(
            children: [
              for (var i = 0; i < klienState.klien.length; i++)
                ListTile(
                  title: Text(klienState.klien[i]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      klienState.hapus(i);
                    },
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TambahPage()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
