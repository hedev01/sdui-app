import 'dart:convert';

import 'package:server_driven_ui/core/constans.dart';
import 'package:server_driven_ui/features/login/data/models/login_screen_model.dart';
import 'package:http/http.dart' as http;

class LoginRemoteDatasource {
  Future<LoginScreenModel> getLoginScreen() async {
    final response = await http.get(
      Uri.parse('${Constans.baseUrl}/api/Screen/Login'),
    );

    final data = jsonDecode(response.body);
    return LoginScreenModel.fromJson(data);
  }
}
