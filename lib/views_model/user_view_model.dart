// Sans utilisation de provider
import 'package:app4_mvvm_ingc_esmt/repositories/user_repository.dart';
import 'package:app4_mvvm_ingc_esmt/utils/models/user-model.dart';


class UserViewModel {
 final UserRepository repository;// Polymorphisme
 
 UserViewModel(this.repository);

 // Déclaration des variable d'état qui gère l'affichage
 List<UserModel> utilisateurs = [];

 String? erreur;

 bool isLoading = false;

Future<void> chargementUtilisateur() async {
erreur = null;
isLoading = true;
try {
  utilisateurs = await repository.fetchAllUsers(); 
} catch (e) {
    erreur = e.toString();
} finally {
    isLoading = false;
  }
 }
}