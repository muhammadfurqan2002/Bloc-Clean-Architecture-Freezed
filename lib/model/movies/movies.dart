import 'package:freezed_annotation/freezed_annotation.dart';

part 'movies.freezed.dart';
part 'movies.g.dart';

@freezed
abstract class MoviesModel with _$MoviesModel {
  factory MoviesModel({
    @JsonKey(name: 'total') @Default(0) int total,
    @JsonKey(name: 'page') @Default(0) int page,
    @JsonKey(name: 'pages') @Default(0) int pages,
    @JsonKey(name: 'tv_shows') @Default([]) List<TvShow> tvShows,
  }) = _MoviesModel;

  factory MoviesModel.fromJson(Map<String, dynamic> json) =>
      _$MoviesModelFromJson(json);
}

@freezed
abstract class TvShow with _$TvShow {
  factory TvShow({
    @JsonKey(name: 'id') @Default(0) int id,
    @JsonKey(name: 'name') @Default('') String name,
    @JsonKey(name: 'permalink') @Default('') String permalink,
    @JsonKey(name: 'start_date') @Default('') String startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'country') @Default('') String country,
    @JsonKey(name: 'network') @Default('') String network,
    @JsonKey(name: 'status') @Default('') String status,
    @JsonKey(name: 'image_thumbnail_path') @Default('') String imageThumbnailPath,
  }) = _TvShow;

  factory TvShow.fromJson(Map<String, dynamic> json) => _$TvShowFromJson(json);
}
// flutter pub run build_runner build --delete-conflicting-outputs
