class AppException implements Exception {
  final _message;
  final _prifix;
  AppException([this._message, this._prifix]);
  @override
  String toString() {
    return '$_prifix$_message';
  }
}

class FatchDataException extends AppException {
  FatchDataException([String? message]) : super('error during cumunication');
}

class BedRequsetException extends AppException {
  BedRequsetException([String? message]) : super('Invalied Requset');
}

class UnauthorisedException extends AppException {
  UnauthorisedException([String? message]) : super('Unauthorised Requset');
}

class InvaliedinputException extends AppException {
  InvaliedinputException([String? message]) : super('Invalied Input');
}
