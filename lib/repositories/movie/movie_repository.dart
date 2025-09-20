import 'package:bloc_mvvm/model/movies/movies.dart';

abstract class MovieRepository{
  Future<MoviesModel> fetchMovies();
}