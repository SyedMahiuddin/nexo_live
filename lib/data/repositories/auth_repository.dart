import '../models/user_model.dart';
import '../services/storage_service.dart';

class AuthRepository {
  final StorageService _storageService;

  AuthRepository(this._storageService);

  Future<UserModel?> getCurrentUser() async {
    // Mock implementation - check if user data exists
    final userData = await _storageService.getUserData();
    if (userData != null) {
      return UserModel.fromJson(userData);
    }
    return null;
  }

  Future<UserModel> login(String username, String password) async {
    // Mock login - simulate API call
    await Future.delayed(const Duration(seconds: 1));

    final user = UserModel(
      id: '1',
      username: username,
      displayName: username,
      avatar: 'https://i.pravatar.cc/150?img=1',
      createdAt: DateTime.now(),
    );

    await _storageService.saveUserData(user.toJson());
    return user;
  }

  Future<UserModel> updateProfile({
    String? gender,
    int? age,
    String? displayName,
    String? bio,
  }) async {
    final currentUser = await getCurrentUser();
    if (currentUser == null) {
      throw Exception('User not found');
    }

    final updatedUser = currentUser.copyWith(
      gender: gender ?? currentUser.gender,
      age: age ?? currentUser.age,
      displayName: displayName ?? currentUser.displayName,
      bio: bio ?? currentUser.bio,
    );

    await _storageService.saveUserData(updatedUser.toJson());
    return updatedUser;
  }

  Future<void> logout() async {
    await _storageService.clearUserData();
  }
}