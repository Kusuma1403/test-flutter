import 'package:material_ui/material_ui.dart';

class StepperPage extends StatefulWidget {
  const StepperPage({super.key});

  @override
  State<StepperPage> createState() => _StepperPageState();
}

class _StepperPageState extends State<StepperPage> {
  final judul = ['Nama', 'Lingkar kepala (cm)', 'Warna rambut', 'Catatan'];
  final isian = List.generate(4, (_) => TextEditingController());
  int aktif = 0;
  bool menyimpan = false;
  bool pernahGagal = false;

  bool terisi(int i) => isian[i].text.trim().isNotEmpty;

  bool bisaKe(int tujuan) {
    for (var i = 0; i < tujuan; i++) {
      if (!terisi(i)) return false;
    }
    return true;
  }

  void pindah(int tujuan) {
    if (bisaKe(tujuan)) {
      setState(() => aktif = tujuan);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi langkah sebelumnya dulu')),
      );
    }
  }

  Future<void> selesai() async {
    if (!bisaKe(4)) {
      tampil('Mohon melengkapi data terlebih dahulu');
      return;
    }
    setState(() => menyimpan = true);
    try {
      await Future.delayed(const Duration(seconds: 2));
      if (!pernahGagal) {
        pernahGagal = true;
        throw Exception('server tidak merespons'); // sengaja gagal
      }
      tampil('Data sudah lengkap');
    } catch (e) {
      tampil('Gagal menyimpan. Isian Anda masih ada, silakan kirim ulang.'); // TODO 1: pesan gagal yang jelas
    } finally {
      if (mounted) {
        // TODO 2: matikan loading
        setState(() => menyimpan = false);
      }
    }
  }

  void tampil(String pesan) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  void dispose() {
    for (final c in isian) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengukuran')),
      body: menyimpan
      ? const Center(child: CircularProgressIndicator())
      :SafeArea(
          child: Stepper(
            currentStep: aktif,
            onStepTapped: pindah,
            onStepContinue: () {
              if (aktif < 3) {
                pindah(aktif + 1);
              } else {
                selesai();
              }
            },
            onStepCancel: () {
              if (aktif > 0) pindah(aktif - 1);
            },
            steps: [
              for (var i = 0; i < 4; i++)
                Step(
                  title: Text(judul[i]),
                  content: TextField(controller: isian[i]),
                  isActive: i == aktif,
                ),
            ],
          ),
      ),

    );
  }
}
