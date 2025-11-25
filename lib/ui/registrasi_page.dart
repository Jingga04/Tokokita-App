import 'package:flutter/material.dart';
import 'package:tokokita/bloc/registrasi_bloc.dart';
import 'package:tokokita/widget/success_dialog.dart';
import 'package:tokokita/widget/warning_dialog.dart';

class RegistrasiPage extends StatefulWidget {
  const RegistrasiPage({Key? key}) : super(key: key);

  @override
  _RegistrasiPageState createState() => _RegistrasiPageState();
}

class _RegistrasiPageState extends State<RegistrasiPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  final _namaTextboxController = TextEditingController();
  final _emailTextboxController = TextEditingController();
  final _passwordTextboxController = TextEditingController();
  final _passwordKonfirmasiController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF8C42),
        elevation: 4,
        title: const Text(
          "Registrasi",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),

                // Header Text
                Text(
                  "Buat Akun Baru",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFDD6E00),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),

                inputField(_namaTextField(), "👤"),
                inputField(_emailTextField(), "📩"),
                inputField(_passwordTextField(), "🔒"),
                inputField(_passwordKonfirmasiTextField(), "🔁"),

                const SizedBox(height: 25),

                _buttonRegistrasi(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Wrapper card untuk textfield biar aestetik
  Widget inputField(Widget field, String emoji) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(child: field),
        ],
      ),
    );
  }

  // --- Form TextFields ---
  Widget _namaTextField() {
    return TextFormField(
      decoration: const InputDecoration(
        border: InputBorder.none,
        hintText: "Nama Lengkap",
      ),
      controller: _namaTextboxController,
      validator: (value) {
        if (value == null || value.length < 3) {
          return "Nama minimal 3 karakter";
        }
        return null;
      },
    );
  }

  Widget _emailTextField() {
    return TextFormField(
      decoration: const InputDecoration(
        border: InputBorder.none,
        hintText: "Email",
      ),
      keyboardType: TextInputType.emailAddress,
      controller: _emailTextboxController,
      validator: (value) {
        if (value == null || value.isEmpty) return 'Email wajib diisi';
        String pattern =
            r'^([a-zA-Z0-9_.+-])+\@([a-zA-Z0-9-]+\.)+([a-zA-Z]{2,4})$';
        if (!RegExp(pattern).hasMatch(value)) return "Format email salah";
        return null;
      },
    );
  }

  Widget _passwordTextField() {
    return TextFormField(
      decoration: const InputDecoration(
        border: InputBorder.none,
        hintText: "Password",
      ),
      obscureText: true,
      controller: _passwordTextboxController,
      validator: (value) {
        if (value == null || value.length < 6) {
          return "Minimal 6 karakter";
        }
        return null;
      },
    );
  }

  Widget _passwordKonfirmasiTextField() {
    return TextFormField(
      decoration: const InputDecoration(
        border: InputBorder.none,
        hintText: "Konfirmasi Password",
      ),
      obscureText: true,
      controller: _passwordKonfirmasiController,
      validator: (value) {
        if (value != _passwordTextboxController.text) {
          return "Tidak sesuai dengan password";
        }
        return null;
      },
    );
  }

  // Tombol Registrasi Estetik
  Widget _buttonRegistrasi() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFF8C42),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 6,
        shadowColor: Colors.orangeAccent,
      ),
      child: _isLoading
          ? const CircularProgressIndicator(color: Colors.white)
          : const Text(
              "Daftar Sekarang",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
      onPressed: _isLoading
          ? null
          : () {
              if (_formKey.currentState!.validate()) {
                _submit();
              }
            },
    );
  }

  // --- Submit Function ---
  void _submit() {
    setState(() => _isLoading = true);

    RegistrasiBloc.registrasi(
          nama: _namaTextboxController.text,
          email: _emailTextboxController.text,
          password: _passwordTextboxController.text,
        )
        .then((value) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => SuccessDialog(
              description: "Registrasi berhasil, silahkan login ❤",
              okClick: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
            ),
          );
        })
        .catchError((error) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const WarningDialog(
              description: "Registrasi gagal, coba lagi 😭",
            ),
          );
        })
        .whenComplete(() {
          setState(() => _isLoading = false);
        });
  }
}
