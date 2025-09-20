import 'package:bloc_mvvm/config/app_ruls.dart';
import 'package:bloc_mvvm/data/network/network_service_api.dart';
import 'package:bloc_mvvm/model/movies/movies.dart';
import 'package:bloc_mvvm/repositories/movie/movie_repository.dart';

class HttpMovieRepository implements MovieRepository{
  final _api=NetworkApiService();
  @override
  Future<MoviesModel> fetchMovies() async{
    final res=await _api.getGetAPi(AppUrl.moviesApi);

    return MoviesModel.fromJson(res);
  }

}