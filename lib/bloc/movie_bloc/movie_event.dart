import 'package:equatable/equatable.dart';

abstract class MovieEvent extends Equatable{
  const MovieEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}


class FetchMoviesEvent extends MovieEvent{}