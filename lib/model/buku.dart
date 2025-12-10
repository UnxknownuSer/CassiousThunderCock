class Buku {
  int? id;
  String? kodeBuku;
  String? judulBuku;
  String? penulis;
  int? halaman;
  String? deskripsi;

  Buku(
      {this.id,
      this.kodeBuku,
      this.judulBuku,
      this.penulis,
      this.halaman,
      this.deskripsi});

  factory Buku.fromJson(Map<String, dynamic> obj) {
    return Buku(
      id: obj['id'] is int
          ? obj['id']
          : int.tryParse(obj['id'].toString()),
      kodeBuku: obj['kode_buku'],
      judulBuku: obj['judul_buku'],
      penulis: obj['penulis'],
      halaman: obj['halaman'] is int
          ? obj['halaman']
          : int.tryParse(obj['halaman'].toString()),
      deskripsi: obj['deskripsi'],
    );
  }
}
