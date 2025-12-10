import 'package:flutter/material.dart';
import 'package:perpustakaan/model/buku.dart';
import 'package:perpustakaan/ui/buku_form.dart';
import 'package:perpustakaan/bloc/buku_bloc.dart';

class BukuDetail extends StatefulWidget {
  Buku? buku;
  VoidCallback? onRefresh;

  BukuDetail({Key? key, this.buku, this.onRefresh}) : super(key: key);

  @override
  _BukuDetailState createState() => _BukuDetailState();
}

class _BukuDetailState extends State<BukuDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Buku'),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              "Kode : ${widget.buku!.kodeBuku}",
              style: const TextStyle(fontSize: 20.0),
            ),
            Text(
              "Judul : ${widget.buku!.judulBuku}",
              style: const TextStyle(fontSize: 18.0),
            ),
            Text(
              "Penulis : ${widget.buku!.penulis}",
              style: const TextStyle(fontSize: 18.0),
            ),
            Text(
              "deskripsi : ${widget.buku!.deskripsi}",
              style: const TextStyle(fontSize: 18.0),
            ),
            Text(
              "Halaman : ${widget.buku!.halaman.toString()}",
              style: const TextStyle(fontSize: 18.0),
            ),
            _tombolHapusEdit()
          ],
        ),
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        OutlinedButton(
          child: const Text("EDIT"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BukuForm(
                  buku: widget.buku!,
                ),
              ),
            );
          },
        ),
        OutlinedButton(
          child: const Text("DELETE"),
          onPressed: () => confirmHapus(),
        ),
      ],
    );
  }

  void confirmHapus() {
    AlertDialog alertDialog = AlertDialog(
      content: const Text("Yakin ingin menghapus data ini?"),
      actions: [
        OutlinedButton(
          child: const Text("Ya"),
          onPressed: () async {
            bool success = await BukuBloc.deleteBuku(id: widget.buku!.id);
            Navigator.pop(context);
            if (success) {
              // Call refresh callback to reload the list
              widget.onRefresh?.call();
              Navigator.pop(context, true);
            } else {
              showDialog(
                context: context,
                builder: (context) => const AlertDialog(
                  content: Text("Gagal menghapus data."),
                ),
              );
            }
          },
        ),
        OutlinedButton(
          child: const Text("Batal"),
          onPressed: () => Navigator.pop(context),
        )
      ],
    );

    showDialog(
      context: context,
      builder: (context) => alertDialog,
    );
  }


}
