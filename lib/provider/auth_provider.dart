import 'package:flutter/material.dart';
import 'package:http/http.dart';

class AuthProvider with ChangeNotifier {
  Future<void> Login(String username, String password) async {
    try {
      Response response = await post(
        Uri.parse('https://dummyjson.com/user/login'),
        body: {'username': username, 'password': password},
      );
      if (response.statusCode == 200) {
        print('successful');
      } else {
        print('falled');
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
