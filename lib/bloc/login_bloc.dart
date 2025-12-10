import 'dart:convert';

import 'package:perpustakaan/helpers/api.dart';
import 'package:perpustakaan/helpers/api_url.dart';
import 'package:perpustakaan/model/login.dart';

class LoginBloc {
  static Future<Login> login({String? email, String? password}) async {
    String apiUrl = ApiUrl.login;
    var body = {
      "email": email,
      "password": password,
    };

    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);
    print(jsonObj);
    return Login.fromJson(jsonObj);
  }
}
