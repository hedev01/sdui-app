import 'dart:convert';

import 'package:server_driven_ui/features/login/data/models/login_screen_model.dart';
import 'package:http/http.dart' as http;

class LoginRemoteDatasource {
  Future<LoginScreenModel> getLoginScreen() async {
    final response = await http.get(
      Uri.parse('http://192.168.1.55:8003/api/Screen/Login'),
    );

    final data = jsonDecode(response.body);
    return LoginScreenModel.fromJson(data);
  }
}
