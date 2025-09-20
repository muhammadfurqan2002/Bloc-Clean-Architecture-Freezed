import 'package:bloc_mvvm/config/routes/routes.dart';
import 'package:bloc_mvvm/config/routes/routes_name.dart';
import 'package:bloc_mvvm/repositories/auth/login_http_request.dart';
import 'package:bloc_mvvm/repositories/auth/login_repo.dart';
import 'package:bloc_mvvm/repositories/movie/http_movie_repository.dart';
import 'package:bloc_mvvm/repositories/movie/movie_repository.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

GetIt getIt=GetIt.instance;

void main() {
  servicesLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: RoutesName.splashScreen,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}

void servicesLocator(){
  getIt.registerLazySingleton<LoginRepository>(()=>LoginHttpRepository());
  getIt.registerLazySingleton<MovieRepository>(()=>HttpMovieRepository());
}