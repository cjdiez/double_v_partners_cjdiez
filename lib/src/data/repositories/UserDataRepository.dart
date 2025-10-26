import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/data/repositories/DbRepository.dart';
import 'package:double_v_partners_cjdiez/src/domain/repositories/UserRepository.dart';

class UserDataRepository implements UserRepository {
  final DbRepository dbRepository;

  UserDataRepository(this.dbRepository);

  @override
  Future<List<User>> getUsers() async {
    final list = await dbRepository.getList(User.getModelName());
    return usersFromJson(list);
  }

  @override
  Future<void> saveUser(User user) async {
    final list = (await dbRepository.getList(User.getModelName())).toList();
    list.add(user.toJson());
    await dbRepository.saveList(User.getModelName(), list.map((e) => e as Object).toList());
  }
}
