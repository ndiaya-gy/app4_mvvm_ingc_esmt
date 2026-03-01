import 'package:app4_mvvm_ingc_esmt/repositories/user_repository.dart';
import 'package:app4_mvvm_ingc_esmt/utils/models/user-model.dart';

class FirestorUserRepository implements UserRepository {
  @override
  Future<UserModel> deleteUser(int identifiant) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() {
    // TODO: implement fetchAllUsers
    //Récupération des donnees depuis firestore 
    throw UnimplementedError();
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
    // TODO: implement fetchUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }

 
}