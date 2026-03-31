import 'package:demo/feature/auth/repository/auth_repositry.dart';
import 'package:flutter/foundation.dart';

class AuthViewmodal with ChangeNotifier {
  final _myRepo = AuthRepositry();

  bool _isLoading = false;
  String? _errorMessage;
  dynamic _user;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  dynamic get user => _user;

  Future<void> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final value = await _myRepo.login(username, password);
      _user = value;

      if (kDebugMode) print('Login success: $value');
    } catch (error, stackTrace) {
      _errorMessage = error.toString();

      if (kDebugMode) {
        print('Login error: $error');
        print(stackTrace);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final value = await _myRepo.register(username, password);
      _user = value;

      if (kDebugMode) print('Register success: $value');
    } catch (error, stackTrace) {
      _errorMessage = error.toString();

      if (kDebugMode) {
        print('Register error: $error');
        print(stackTrace);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
