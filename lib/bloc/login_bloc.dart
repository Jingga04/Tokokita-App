import 'package:tokokita/helpers/api.dart';
import 'package:tokokita/helpers/api_url.dart';
import 'package:tokokita/model/login.dart';

class LoginBloc {
  static Future<Login> login({String? email, String? password}) async {
    String apiUrl = ApiUrl.login;

    var body = {"email": email, "password": password};

    var response = await Api().post(apiUrl, body);

    // response sudah berupa Map<String, dynamic>, langsung digunakan
    return Login.fromJson(response);
  }
}
