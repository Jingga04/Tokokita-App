import 'package:flutter/material.dart';
import 'package:tokokita/bloc/produk_bloc.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/ui/produk_page.dart';
import 'package:tokokita/widget/warning_dialog.dart';

class ProdukForm extends StatefulWidget {
  final Produk? produk;

  const ProdukForm({Key? key, this.produk}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  String judul = "Tambah Produk";
  String tombolSubmit = "Simpan";

  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isUpdate();
  }

  void _isUpdate() {
    if (widget.produk != null) {
      judul = "Ubah Produk";
      tombolSubmit = "Perbarui";

      _kodeProdukTextboxController.text = widget.produk!.kodeProduk ?? '';
      _namaProdukTextboxController.text = widget.produk!.namaProduk ?? '';
      _hargaProdukTextboxController.text =
          widget.produk!.hargaProduk.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(judul),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFA726),
              Color(0xFFFF7043),
              Color(0xFFEF5350),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 120),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _customFormField(
                      controller: _kodeProdukTextboxController,
                      label: "Kode Produk",
                      icon: Icons.qr_code),
                  const SizedBox(height: 15),
                  _customFormField(
                      controller: _namaProdukTextboxController,
                      label: "Nama Produk",
                      icon: Icons.shopping_bag),
                  const SizedBox(height: 15),
                  _customFormField(
                      controller: _hargaProdukTextboxController,
                      label: "Harga",
                      icon: Icons.price_change,
                      keyboardType: TextInputType.number),
                  const SizedBox(height: 35),
                  _buttonSubmit(),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _customFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white, fontSize: 18),
        keyboardType: keyboardType,
        validator: (value) {
          if (value == null || value.isEmpty) return "$label harus diisi";
          if (label == "Harga" && int.tryParse(value) == null) {
            return "Harga harus berupa angka";
          }
          return null;
        },
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white),
          labelText: label,
          labelStyle: TextStyle(color: Colors.white.withOpacity(0.8)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        ),
      ),
    );
  }

  Widget _buttonSubmit() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orangeAccent.shade700,
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.3),
      ),
      onPressed: _isLoading
          ? null
          : () {
              if (_formKey.currentState!.validate()) {
                widget.produk != null ? _ubah() : _simpan();
              }
            },
      child: _isLoading
          ? const CircularProgressIndicator(color: Colors.white)
          : Text(
              tombolSubmit,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
    );
  }

  void _simpan() {
    setState(() => _isLoading = true);

    Produk createProduk = Produk(id: null);
    createProduk.kodeProduk = _kodeProdukTextboxController.text;
    createProduk.namaProduk = _namaProdukTextboxController.text;
    createProduk.hargaProduk = int.parse(_hargaProdukTextboxController.text);

    ProdukBloc.addProduk(produk: createProduk)
        .then((value) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ProdukPage()),
          );
        })
        .catchError((error) {
          showDialog(
            context: context,
            builder: (context) => const WarningDialog(
              description: "Simpan gagal, silahkan coba lagi",
            ),
          );
        })
        .whenComplete(() => setState(() => _isLoading = false));
  }

  void _ubah() {
    setState(() => _isLoading = true);

    Produk updateProduk = Produk(
      id: widget.produk!.id,
      kodeProduk: _kodeProdukTextboxController.text,
      namaProduk: _namaProdukTextboxController.text,
      hargaProduk: int.parse(_hargaProdukTextboxController.text),
    );

    ProdukBloc.updateProduk(produk: updateProduk)
        .then((value) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ProdukPage()),
          );
        })
        .catchError((error) {
          showDialog(
            context: context,
            builder: (context) => const WarningDialog(
              description: "Gagal update data, coba lagi!",
            ),
          );
        })
        .whenComplete(() => setState(() => _isLoading = false));
  }
}
