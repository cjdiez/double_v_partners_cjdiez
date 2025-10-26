import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/domain/repositories/UserRepository.dart';
import 'package:double_v_partners_cjdiez/src/domain/usecases/save_user_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'save_user_use_case_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late SaveUserUseCase useCase;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    useCase = SaveUserUseCase(mockUserRepository);
  });

  final testUser = User(name: 'Test', lastName: 'User', birthDate: '2000-01-01', addresses: []);

  test('should call saveUser on the repository', () async {
    // Arrange
    when(mockUserRepository.saveUser(any)).thenAnswer((_) async => {});

    // Act
    await useCase.call(testUser);

    // Assert
    verify(mockUserRepository.saveUser(testUser));
    verifyNoMoreInteractions(mockUserRepository);
  });
}
