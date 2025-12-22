import 'package:keyvo/features/auth/domain/auth_repository.dart';
import 'package:keyvo/features/auth/domain/user_entity.dart';
import 'auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<UserEntity?> getCurrentUser() async {
    final session = remote.session;
    final user = session?.user;

    if (user == null) return null;

    return UserEntity(id: user.id, email: user.email ?? '');
  }

  @override
  Future<UserEntity> signInWithEmail(String email, String password) async {
    final response = await remote.signInWithEmail(email, password);
    final user = response.user!;

    return UserEntity(id: user.id, email: user.email ?? '');
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    await remote.signInWithGoogle();

    final session = remote.session;
    final user = session?.user;

    if (user == null) {
      throw Exception('Google sign-in failed');
    }

    return UserEntity(id: user.id, email: user.email ?? '');
  }

  @override
  Future<void> signOut() {
    return remote.signOut();
  }
}
