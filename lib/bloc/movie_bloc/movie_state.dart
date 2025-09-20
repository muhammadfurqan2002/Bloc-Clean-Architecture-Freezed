
import 'package:bloc_mvvm/data/response/api_response.dart';
import 'package:bloc_mvvm/model/movies/movies.dart';
import 'package:equatable/equatable.dart';

class MovieState extends Equatable{

  final ApiResponse<MoviesModel> movieList;

  const MovieState({
    required this.movieList
  });

  MovieState copyWith({ ApiResponse<MoviesModel>? movieList}){
    return MovieState(movieList: movieList??this.movieList);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [movieList];

}
