import 'package:financy_app/features/sign_up/sign_up_controller.dart';
import 'package:financy_app/services/auth_service.dart';
import 'package:financy_app/services/firebase_auth_service.dart';
import 'package:financy_app/services/mock_auth_service.dart';
import 'package:get_it/get_it.dart';

import 'features/sign_in/sign_in_controller.dart';

final locator = GetIt.instance;

void setupDependencies(){
 //Aqui significa que esse mock será criado quando necessário e não desde o inicio da aplicação
 locator.registerLazySingleton<AuthService>(() => FirebaseAuthService());

 locator.registerFactory<SignInController>(
         () => SignInController(locator.get<AuthService>()));

 locator.registerFactory<SignUpController>(
         () => SignUpController(locator.get<AuthService>()));

 //Aqui ele cria o novo metodo que a gente assina, no caso o de cima.
 //locator.get();
}