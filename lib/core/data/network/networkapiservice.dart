import 'dart:convert';
import 'dart:io';

import 'package:demo/core/data/app_exception.dart';
import 'package:http/http.dart' as http;

class Networkapiservice {
  Future getGetApiResponse(String url) async {
    dynamic responseJson;
    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(Duration(seconds: 10));
      responseJson = returnResponce(response);
    } on SocketException {
      throw FatchDataException('No Internet Conection');
    }
    return responseJson;
  }

  Future getPostApiResponse(String url, dynamic data) async {
    dynamic responseJson;
    try {
      http.Response response = await http
          .post(
            Uri.parse(url),
            body: jsonEncode(data),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(Duration(seconds: 10));
      responseJson = returnResponce(response);
    } on SocketException {
      throw FatchDataException('No Internet Conection');
    }
    return responseJson;
  }

  dynamic returnResponce(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BedRequsetException('Bad request');
      case 401:
        throw UnauthorisedException('Unauthorised');
      case 404:
        throw FatchDataException('Not found');
      case 500:
        throw FatchDataException('Internal server error');
      default:
        throw FatchDataException(
          'Error occurred while communicating with server '
          'with status code: ${response.statusCode}',
        );
    }
  }
}
