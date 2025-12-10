import 'dart:convert';

import 'package:perpustakaan/helpers/api.dart';
import 'package:perpustakaan/helpers/api_url.dart';
import 'package:perpustakaan/model/buku.dart';
import 'dart:developer' as developer;

class BukuBloc {
  static Future<List<Buku>> getBuku() async {
    String apiUrl = ApiUrl.listBuku;
    var response = await Api().get(apiUrl);
    var jsonObj = json.decode(response.body);
    List<dynamic> listBuku =
        jsonObj is List ? jsonObj : (jsonObj as Map<String, dynamic>)['data'];
    List<Buku> buku = [];
    for (int i = 0; i < listBuku.length; i++) {
      buku.add(Buku.fromJson(listBuku[i]));
    }
    return buku;
  }

  static Future<bool> addBuku({Buku? buku}) async {
    String apiUrl = ApiUrl.createBuku;

    var body = {
      "kode_buku": buku!.kodeBuku,
      "judul_buku": buku.judulBuku,
      "penulis": buku.penulis,
      "deskripsi": buku.deskripsi,
      "halaman": buku.halaman.toString(),
    };

    try {
      var response = await Api().post(apiUrl, body);
      print('addBuku: $response');
      if (response != null && response.statusCode != null) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          return true;
        }
      }
      if (response != null && response.body != null && response.body.isNotEmpty) {
        try {
          var jsonObj = json.decode(response.body);
          if (jsonObj is Map && (jsonObj['status'] == true || jsonObj['data'] != null)) {
            return true;
          }
        } catch (e) {
          print('addBuku: JSON decode error: $e');
        }
      }
      return false;
    } catch (e) {
      print('addBuku error: $e');
      return false;
    }
  }

  static Future<bool> updateBuku({required Buku buku}) async {
    String apiUrl = ApiUrl.updateBuku(buku.id!);

    var body = {
      "kode_buku": buku.kodeBuku,
      "judul_buku": buku.judulBuku,
      "penulis": buku.penulis,
      "deskripsi": buku.deskripsi,
      "halaman": buku.halaman.toString(),
    };
    print("Body : $body");

    try {
      var response = await Api().put(apiUrl, body);
      print('Update response: $response');
      if (response != null && response.statusCode != null) {
        if (response.statusCode == 200 || response.statusCode == 204) {
          return true;
        }
      }
      if (response != null && response.body != null && response.body.isNotEmpty) {
        try {
          var jsonObj = json.decode(response.body);
          return jsonObj['data'] == true || jsonObj['status'] == true;
        } catch (e) {
          print('Update error: $e');
        }
      }
      return false;
    } catch (e) {
      print('Update error: $e');
      return false;
    }
  }

  static Future<bool> deleteBuku({int? id}) async {
    String apiUrl = ApiUrl.deleteBuku(id!);

    try {
      var response = await Api().delete(apiUrl);
      if (response != null && response.statusCode != null) {
        if (response.statusCode == 200 || response.statusCode == 204) {
          return true;
        }
      }
      if (response != null && response.body != null && response.body.isNotEmpty) {
        try {
          var jsonObj = json.decode(response.body);
          return jsonObj['data'] == true || jsonObj['status'] == true;
        } catch (e) {
          print('deleteBuku: JSON decode error: $e');
        }
      }
      return false;
    } catch (e) {
      print('deleteBuku error: $e');
      return false;
    }
  }
}
