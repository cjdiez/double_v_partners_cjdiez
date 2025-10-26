import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/domain/repositories/UserRepository.dart';

class SaveUserUseCase {
  final UserRepository userRepository;

  SaveUserUseCase(this.userRepository);

  Future<void> call(User user) {
    return userRepository.saveUser(user);
  }
}
