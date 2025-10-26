import 'package:double_v_partners_cjdiez/src/data/models/User.dart';
import 'package:double_v_partners_cjdiez/src/domain/usecases/get_users_use_case.dart';
import 'package:double_v_partners_cjdiez/src/domain/usecases/save_user_use_case.dart';
import 'package:double_v_partners_cjdiez/src/presentation/viewmodels/UserViewModel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'user_view_model_test.mocks.dart';

@GenerateMocks([GetUsersUseCase, SaveUserUseCase])
void main() {
  late UserViewModel viewModel;
  late MockGetUsersUseCase mockGetUsersUseCase;
  late MockSaveUserUseCase mockSaveUserUseCase;

  setUp(() {
    mockGetUsersUseCase = MockGetUsersUseCase();
    mockSaveUserUseCase = MockSaveUserUseCase();
    viewModel = UserViewModel(
      getUsersUseCase: mockGetUsersUseCase,
      saveUserUseCase: mockSaveUserUseCase,
    );
  });

  final testUser = User(name: 'Test', lastName: 'User', birthDate: '2000-01-01', addresses: []);
  final testUsers = [testUser];

  test('initial state is correct', () {
    expect(viewModel.users, []);
    expect(viewModel.isLoading, false);
  });

  group('getUsers', () {
    test('calls GetUsersUseCase and updates users list', () async {
      // Arrange
      when(mockGetUsersUseCase.call()).thenAnswer((_) async => testUsers);

      // Act
      final future = viewModel.getUsers();

      // Assert first that loading state is true
      expect(viewModel.isLoading, true);

      // Await the future to complete
      await future;

      // Assert final state
      expect(viewModel.users, testUsers);
      expect(viewModel.isLoading, false);
      verify(mockGetUsersUseCase.call());
      verifyNoMoreInteractions(mockGetUsersUseCase);
    });
  });

  group('saveUser', () {
    test('calls SaveUserUseCase and refreshes users list', () async {
      // Arrange
      when(mockSaveUserUseCase.call(any)).thenAnswer((_) async => {});
      when(mockGetUsersUseCase.call()).thenAnswer((_) async => testUsers);

      // Act
      await viewModel.saveUser(testUser);

      // Assert
      verify(mockSaveUserUseCase.call(testUser)).called(1);
      verify(mockGetUsersUseCase.call()).called(1); // Should be called to refresh
      expect(viewModel.users, testUsers);
    });
  });
}
