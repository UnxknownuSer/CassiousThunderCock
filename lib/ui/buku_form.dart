import 'package:flutter/material.dart';
import 'package:perpustakaan/model/buku.dart';
import 'package:perpustakaan/ui/buku_page.dart';

import '../bloc/buku_bloc.dart';
import '../widget/warning_dialog.dart';

class BukuForm extends StatefulWidget {
  Buku? buku;

  BukuForm({Key? key, this.buku}) : super(key: key);

  @override
  _BukuFormState createState() => _BukuFormState();
}

class _BukuFormState extends State<BukuForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String judul = "Tambah Buku";
  String tombolSubmit = "Simpan";

  final _kodeBukuTextboxController = TextEditingController();
  final _judulBukuTextboxController = TextEditingController();
  final _halamanBukuTextboxController = TextEditingController();
  final _penulisTextboxController = TextEditingController();
  final _deskripsiBukuTextboxController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isUpdate();
  }

  isUpdate() {
    if (widget.buku != null) {
      setState(() {
        judul = "Ubah Buku";
        tombolSubmit = "Ubah";
        _kodeBukuTextboxController.text = widget.buku!.kodeBuku!;
        _judulBukuTextboxController.text = widget.buku!.judulBuku!;
        _penulisTextboxController.text = widget.buku!.penulis!;
        _deskripsiBukuTextboxController.text = widget.buku!.deskripsi!;
        _halamanBukuTextboxController.text =
            widget.buku!.halaman.toString();
      });
    } else {
      judul = "Tambah Buku";
      tombolSubmit = "Simpan";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _kodeBukuTextField(),
                _judulBukuTextField(),
                _halamanBukuTextField(),
                _penulisBukuTextField(),
                _deskripsiBukuTextField(),
                _buttonSubmit()
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _kodeBukuTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Kode Buku"),
      keyboardType: TextInputType.text,
      controller: _kodeBukuTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Kode Buku harus diisi";
        }
        return null;
      },
    );
  }

  Widget _judulBukuTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Judul Buku"),
      keyboardType: TextInputType.text,
      controller: _judulBukuTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Judul Buku harus diisi";
        }
        return null;
      },
    );
  }

  Widget _penulisBukuTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Penulis Buku"),
      keyboardType: TextInputType.text,
      controller: _penulisTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Penulis Buku harus diisi";
        }
        return null;
      },
    );
  }

  Widget _deskripsiBukuTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Deskripsi"),
      keyboardType: TextInputType.text,
      controller: _deskripsiBukuTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Deskripsi Buku harus diisi";
        }
        return null;
      },
    );
  }

  Widget _halamanBukuTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Halaman"),
      keyboardType: TextInputType.number,
      controller: _halamanBukuTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Halaman Buku harus diisi";
        }
        return null;
      },
    );
  }

  Widget _buttonSubmit() {
    return OutlinedButton(
      child: Text(tombolSubmit),
      onPressed: () {
        var validate = _formKey.currentState!.validate();
        if (validate) {
          if (!_isLoading) {
            if (widget.buku != null) {
              ubah();
            } else {
              simpan();
            }
          }
        }
      },
    );
  }

  simpan() {
    setState(() {
      _isLoading = true;
    });

    Buku createBuku = Buku(id: null);
    createBuku.kodeBuku = _kodeBukuTextboxController.text;
    createBuku.judulBuku = _judulBukuTextboxController.text;
    createBuku.penulis = _penulisTextboxController.text;
    createBuku.deskripsi = _deskripsiBukuTextboxController.text;
    createBuku.halaman = int.parse(_halamanBukuTextboxController.text);

    print('Submitting buku: ${createBuku.kodeBuku}, ${createBuku.judulBuku}, ${createBuku.halaman}');

    BukuBloc.addBuku(buku: createBuku).then((value) {
      print('addBuku returned: $value');
      setState(() {
        _isLoading = false;
      });
      if (value == true || value == 'success' || value == 1) {
        Navigator.of(context).pop(true);
      } else {
        showDialog(
            context: context,
            builder: (BuildContext context) => const WarningDialog(
                  description: "Simpan gagal, silahkan coba lagi",
                ));
      }
    }, onError: (error) {
      setState(() {
        _isLoading = false;
      });
      showDialog(
          context: context,
          builder: (BuildContext context) => const WarningDialog(
                description: "Simpan gagal, silahkan coba lagi",
              ));
    });
  }

  ubah() {
    setState(() {
      _isLoading = true;
    });

    Buku updateBuku = Buku(id: null);
    updateBuku.id = widget.buku!.id;
    updateBuku.kodeBuku = _kodeBukuTextboxController.text;
    updateBuku.judulBuku = _judulBukuTextboxController.text;
    updateBuku.penulis = _penulisTextboxController.text;
    updateBuku.deskripsi = _deskripsiBukuTextboxController.text;
    updateBuku.halaman = int.parse(_halamanBukuTextboxController.text);

    BukuBloc.updateBuku(buku: updateBuku).then((value) {
      Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => const BukuPage()));
    }, onError: (error) {
      showDialog(
          context: context,
          builder: (BuildContext context) => const WarningDialog(
                description: "Permintaan ubah data gagal, silahkan coba lagi",
              ));
    });

    setState(() {
      _isLoading = false;
    });
  }

  void delete() {
    setState(() {
      _isLoading = true;
    });

    BukuBloc.deleteBuku(id: widget.buku!.id).then(
          (value) {
        setState(() {
          _isLoading = false;
        });
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (BuildContext context) => const BukuPage(),
          ),
        );
      },
      onError: (error) {
        setState(() {
          _isLoading = false;
        });
        showDialog(
          context: context,
          builder: (BuildContext context) => const WarningDialog(
            description: "Permintaan hapus data gagal, silahkan coba lagi",
          ),
        );
      },
    );
  }
}
