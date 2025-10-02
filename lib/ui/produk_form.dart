import 'package:flutter/material.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  // Controller untuk menangkap input
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Produk'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _textboxKodeProduk(),
            _textboxNamaProduk(),
            _textboxHargaProduk(),
            const SizedBox(height: 20),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  Widget _textboxKodeProduk() {
    return TextField(
      controller: _kodeController,
      decoration: const InputDecoration(labelText: "Kode Produk"),
    );
  }

  Widget _textboxNamaProduk() {
    return TextField(
      controller: _namaController,
      decoration: const InputDecoration(labelText: "Nama Produk"),
    );
  }

  Widget _textboxHargaProduk() {
    return TextField(
      controller: _hargaController,
      decoration: const InputDecoration(labelText: "Harga"),
      keyboardType: TextInputType.number,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        String kode = _kodeController.text;
        String nama = _namaController.text;
        String harga = _hargaController.text;

        // Tampilkan hasil input ke snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Kode: $kode, Nama: $nama, Harga: $harga"),
          ),
        );
      },
      child: const Text('Simpan'),
    );
  }
}
