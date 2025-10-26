import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/domain/usecases/get_users_use_case.dart';
import 'package:double_v_partners_cjdiez/src/domain/usecases/save_user_use_case.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {
  final GetUsersUseCase getUsersUseCase;
  final SaveUserUseCase saveUserUseCase;

  UserViewModel({required this.getUsersUseCase, required this.saveUserUseCase});

  List<User> _users = [];
  List<User> get users => _users;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> getUsers() async {
    _isLoading = true;
    notifyListeners();
    _users = await getUsersUseCase();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveUser(User user) async {
    await saveUserUseCase(user);
    await getUsers();
  }
}
