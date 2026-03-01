import 'package:app4_mvvm_ingc_esmt/utils/models/user-model.dart';

abstract class UserRepository {
  Future<List<UserModel>> fetchAllUsers();
  Future<UserModel> fetchUser(int identifiant);
  Future<UserModel> updateUser(UserModel user);
  Future<UserModel> deleteUser(int identifiant); 
}