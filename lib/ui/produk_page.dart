import 'package:flutter/material.dart';
import 'package:tokokita/bloc/logout_bloc.dart';
import 'package:tokokita/bloc/produk_bloc.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/ui/login_page.dart';
import 'package:tokokita/ui/produk_detail.dart';
import 'package:tokokita/ui/produk_form.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({Key? key}) : super(key: key);

  @override
  _ProdukPageState createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5E6), // Soft cream background

      appBar: AppBar(
        elevation: 4,
        backgroundColor: const Color(0xFFFF8C42),
        shadowColor: Colors.orange.shade200,
        title: const Text(
          'List Produk',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              child: const Icon(Icons.add, size: 28, color: Colors.white),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProdukForm()),
                );
              },
            ),
          ),
        ],
      ),

      drawer: Drawer(
        child: Container(
          color: const Color(0xFFFFE8D2),
          child: ListView(
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF8C42), Color(0xFFFFB56B)],
                  ),
                ),
                child: Center(
                  child: Text(
                    "🍊 Menu",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              ListTile(
                title: const Text(
                  'Logout',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                trailing: const Icon(Icons.logout, color: Colors.red),
                onTap: () async {
                  await LogoutBloc.logout();
                  if (!mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      body: FutureBuilder<List<Produk>>(
        future: ProdukBloc.getProduks(),
        builder: (context, snapshot) {
          // >>>>>>> Tambahan logic dummy kalau error <<<<<<<
          if (snapshot.hasError) {
            final dummyList = [
              Produk(id: 1, namaProduk: "Jus Jeruk Segar", hargaProduk: 12000),
              Produk(id: 2, namaProduk: "Es Teh Lemon", hargaProduk: 8000),
              Produk(
                id: 3,
                namaProduk: "Fruit Bowl Orange",
                hargaProduk: 25000,
              ),
              Produk(
                id: 4,
                namaProduk: "Orange Cake Slice",
                hargaProduk: 18000,
              ),
            ];
            return ListProduk(list: dummyList);
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF8C42)),
            );
          }

          var list = snapshot.data!;

          if (list.isEmpty) {
            list = [
              Produk(id: 1, namaProduk: "Jus Jeruk Segar", hargaProduk: 12000),
              Produk(id: 2, namaProduk: "Es Teh Lemon", hargaProduk: 8000),
              Produk(
                id: 3,
                namaProduk: "Fruit Bowl Orange",
                hargaProduk: 25000,
              ),
              Produk(
                id: 4,
                namaProduk: "Orange Cake Slice",
                hargaProduk: 18000,
              ),
            ];
          }

          return ListProduk(list: list);
        },
      ),
    );
  }
}

class ListProduk extends StatelessWidget {
  final List<Produk> list;

  const ListProduk({Key? key, required this.list}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: list.length,
      itemBuilder: (context, i) {
        return ItemProduk(produk: list[i]);
      },
    );
  }
}

class ItemProduk extends StatelessWidget {
  final Produk produk;

  const ItemProduk({Key? key, required this.produk}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProdukDetail(produk: produk)),
        );
      },
      child: Card(
        elevation: 5,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        shadowColor: Colors.orange.shade200.withOpacity(0.5),
        color: const Color(0xFFFFEDD6),

        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          title: Text(
            produk.namaProduk ?? '',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB84A00),
            ),
          ),

          subtitle: Text(
            "Rp ${produk.hargaProduk}",
            style: const TextStyle(fontSize: 15, color: Colors.black54),
          ),

          trailing: const Icon(Icons.chevron_right, color: Colors.orange),
        ),
      ),
    );
  }
}
