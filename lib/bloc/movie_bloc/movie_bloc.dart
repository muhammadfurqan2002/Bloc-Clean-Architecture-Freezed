import 'package:bloc/bloc.dart';
import 'package:bloc_mvvm/bloc/movie_bloc/movie_event.dart';
import 'package:bloc_mvvm/bloc/movie_bloc/movie_state.dart';
import 'package:bloc_mvvm/data/response/api_response.dart';
import 'package:bloc_mvvm/repositories/movie/movie_repository.dart';




class MovieBloc extends Bloc<MovieEvent,MovieState> {
  final MovieRepository movieRepository;
  MovieBloc({required this.movieRepository}) : super(MovieState(movieList: ApiResponse.loading())) {
    on<FetchMoviesEvent>(_fetchMovies);
  }
  void _fetchMovies(FetchMoviesEvent event,Emitter<MovieState> emit)async{

    await movieRepository.fetchMovies().then((val)=>{
      emit.call(state.copyWith(movieList: ApiResponse.completed(val)))
    }).onError((error,stackTrace)=>{
      emit.call(state.copyWith(movieList: ApiResponse.error(error.toString())))
    });
  }
}
