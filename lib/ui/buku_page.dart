import 'package:flutter/material.dart';
import 'package:perpustakaan/model/buku.dart';
import 'package:perpustakaan/ui/login_page.dart';
import 'package:perpustakaan/ui/buku_detail.dart';
import 'package:perpustakaan/ui/buku_form.dart';

import 'package:perpustakaan/bloc/logout_bloc.dart';
import 'package:perpustakaan/bloc/buku_bloc.dart';

class BukuPage extends StatefulWidget {
  const BukuPage({Key? key}) : super(key: key);

  @override
  _BukuPageState createState() => _BukuPageState();
}

class _BukuPageState extends State<BukuPage> {
  late Future<List> _bukuFuture;

  @override
  void initState() {
    super.initState();
    _bukuFuture = BukuBloc.getBuku();
  }

  void _refreshBuku() {
    setState(() {
      _bukuFuture = BukuBloc.getBuku();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('List Buku'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: GestureDetector(
                child: const Icon(Icons.add, size: 26.0),
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BukuForm()),
                  );
                  if (result == true) {
                    _refreshBuku();
                  }
                },
              ),
            )
          ],
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              ListTile(
                title: const Text('Logout'),
                trailing: const Icon(Icons.logout),
                onTap: () async {
                  await LogoutBloc.logout().then((value) => {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginPage()))
                      });
                },
              )
            ],
          ),
        ),
        body: FutureBuilder<List>(
            future: _bukuFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) print(snapshot.error);
              return snapshot.hasData
                  ? ListBuku(
                      list: snapshot.data,
                      onRefresh: _refreshBuku,
                    )
                  : const Center(
                      child: CircularProgressIndicator(),
                    );
            }));
  }
}

class ListBuku extends StatelessWidget {
  final List? list;
  final VoidCallback? onRefresh;
  const ListBuku({Key? key, this.list, this.onRefresh}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: list == null ? 0 : list!.length,
        itemBuilder: (context, i) {
          return ItemBuku(
            buku: list![i],
            onRefresh: onRefresh,
          );
        });
  }
}

class ItemBuku extends StatelessWidget {
  final Buku buku;
  final VoidCallback? onRefresh;

  const ItemBuku({Key? key, required this.buku, this.onRefresh}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BukuDetail(
              buku: buku,
              onRefresh: onRefresh,
            ),
          ),
        );
      },
      child: Card(
        child: ListTile(
          title: Text(buku.judulBuku!),
          subtitle: Text(buku.halaman.toString()),
        ),
      ),
    );
  }
}
