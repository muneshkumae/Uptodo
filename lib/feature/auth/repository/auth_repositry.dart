import 'package:demo/core/data/network/networkapiservice.dart';
import 'package:demo/core/res/app_url.dart';

class AuthRepositry {
  final Networkapiservice _apiServices = Networkapiservice();
  Future<dynamic> loginApi(dynamic data) async {
    try {
      dynamic response = await _apiServices.getPostApiResponse(
        AppUrl.loginEndPoint,
        data,
      );
      return response;
    } catch (e) {
      throw e;
    }
  }

  Future<dynamic> registerApi(dynamic data) async {
    try {
      dynamic response = await _apiServices.getPostApiResponse(
        AppUrl.registerEndpoint,
        data,
      );
      return response;
    } catch (e) {
      throw e;
    }
  }

  Future<dynamic> login(String username, String password) async {
    return await loginApi({
      'username': username,
      'password': password,
      'expiresInMins': 30,
    });
  }

  Future<dynamic> register(String username, String password) async {
    return await _apiServices.getPostApiResponse(AppUrl.registerEndpoint, {
      'username': username,
      'password': password,

      'expiresInMins': 30,
    });
  }
}
