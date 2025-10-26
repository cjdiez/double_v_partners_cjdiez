import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/domain/repositories/UserRepository.dart';
import 'package:double_v_partners_cjdiez/src/domain/usecases/get_users_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'get_users_use_case_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late GetUsersUseCase useCase;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    useCase = GetUsersUseCase(mockUserRepository);
  });

  final testUsers = [
    User(name: 'Test', lastName: 'User', birthDate: '2000-01-01', addresses: [])
  ];

  test('should get users from the repository', () async {
    // Arrange
    when(mockUserRepository.getUsers()).thenAnswer((_) async => testUsers);

    // Act
    final result = await useCase.call();

    // Assert
    expect(result, testUsers);
    verify(mockUserRepository.getUsers());
    verifyNoMoreInteractions(mockUserRepository);
  });
}
