import '../../data/models/User.dart';

abstract class UserRepository {
  Future<List<User>> getUsers();
  Future<void> saveUser(User user);
}
