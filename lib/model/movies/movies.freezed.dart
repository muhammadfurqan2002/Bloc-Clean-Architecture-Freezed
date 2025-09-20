// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movies.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MoviesModel {

@JsonKey(name: 'total') int get total;@JsonKey(name: 'page') int get page;@JsonKey(name: 'pages') int get pages;@JsonKey(name: 'tv_shows') List<TvShow> get tvShows;
/// Create a copy of MoviesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoviesModelCopyWith<MoviesModel> get copyWith => _$MoviesModelCopyWithImpl<MoviesModel>(this as MoviesModel, _$identity);

  /// Serializes this MoviesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoviesModel&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pages, pages) || other.pages == pages)&&const DeepCollectionEquality().equals(other.tvShows, tvShows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,page,pages,const DeepCollectionEquality().hash(tvShows));

@override
String toString() {
  return 'MoviesModel(total: $total, page: $page, pages: $pages, tvShows: $tvShows)';
}


}

/// @nodoc
abstract mixin class $MoviesModelCopyWith<$Res>  {
  factory $MoviesModelCopyWith(MoviesModel value, $Res Function(MoviesModel) _then) = _$MoviesModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total') int total,@JsonKey(name: 'page') int page,@JsonKey(name: 'pages') int pages,@JsonKey(name: 'tv_shows') List<TvShow> tvShows
});




}
/// @nodoc
class _$MoviesModelCopyWithImpl<$Res>
    implements $MoviesModelCopyWith<$Res> {
  _$MoviesModelCopyWithImpl(this._self, this._then);

  final MoviesModel _self;
  final $Res Function(MoviesModel) _then;

/// Create a copy of MoviesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? page = null,Object? pages = null,Object? tvShows = null,}) {
  return _then(_self.copyWith(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,tvShows: null == tvShows ? _self.tvShows : tvShows // ignore: cast_nullable_to_non_nullable
as List<TvShow>,
  ));
}

}


/// Adds pattern-matching-related methods to [MoviesModel].
extension MoviesModelPatterns on MoviesModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MoviesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MoviesModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MoviesModel value)  $default,){
final _that = this;
switch (_that) {
case _MoviesModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MoviesModel value)?  $default,){
final _that = this;
switch (_that) {
case _MoviesModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total')  int total, @JsonKey(name: 'page')  int page, @JsonKey(name: 'pages')  int pages, @JsonKey(name: 'tv_shows')  List<TvShow> tvShows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MoviesModel() when $default != null:
return $default(_that.total,_that.page,_that.pages,_that.tvShows);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total')  int total, @JsonKey(name: 'page')  int page, @JsonKey(name: 'pages')  int pages, @JsonKey(name: 'tv_shows')  List<TvShow> tvShows)  $default,) {final _that = this;
switch (_that) {
case _MoviesModel():
return $default(_that.total,_that.page,_that.pages,_that.tvShows);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total')  int total, @JsonKey(name: 'page')  int page, @JsonKey(name: 'pages')  int pages, @JsonKey(name: 'tv_shows')  List<TvShow> tvShows)?  $default,) {final _that = this;
switch (_that) {
case _MoviesModel() when $default != null:
return $default(_that.total,_that.page,_that.pages,_that.tvShows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MoviesModel implements MoviesModel {
   _MoviesModel({@JsonKey(name: 'total') this.total = 0, @JsonKey(name: 'page') this.page = 0, @JsonKey(name: 'pages') this.pages = 0, @JsonKey(name: 'tv_shows') final  List<TvShow> tvShows = const []}): _tvShows = tvShows;
  factory _MoviesModel.fromJson(Map<String, dynamic> json) => _$MoviesModelFromJson(json);

@override@JsonKey(name: 'total') final  int total;
@override@JsonKey(name: 'page') final  int page;
@override@JsonKey(name: 'pages') final  int pages;
 final  List<TvShow> _tvShows;
@override@JsonKey(name: 'tv_shows') List<TvShow> get tvShows {
  if (_tvShows is EqualUnmodifiableListView) return _tvShows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tvShows);
}


/// Create a copy of MoviesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoviesModelCopyWith<_MoviesModel> get copyWith => __$MoviesModelCopyWithImpl<_MoviesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MoviesModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoviesModel&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pages, pages) || other.pages == pages)&&const DeepCollectionEquality().equals(other._tvShows, _tvShows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,page,pages,const DeepCollectionEquality().hash(_tvShows));

@override
String toString() {
  return 'MoviesModel(total: $total, page: $page, pages: $pages, tvShows: $tvShows)';
}


}

/// @nodoc
abstract mixin class _$MoviesModelCopyWith<$Res> implements $MoviesModelCopyWith<$Res> {
  factory _$MoviesModelCopyWith(_MoviesModel value, $Res Function(_MoviesModel) _then) = __$MoviesModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total') int total,@JsonKey(name: 'page') int page,@JsonKey(name: 'pages') int pages,@JsonKey(name: 'tv_shows') List<TvShow> tvShows
});




}
/// @nodoc
class __$MoviesModelCopyWithImpl<$Res>
    implements _$MoviesModelCopyWith<$Res> {
  __$MoviesModelCopyWithImpl(this._self, this._then);

  final _MoviesModel _self;
  final $Res Function(_MoviesModel) _then;

/// Create a copy of MoviesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? page = null,Object? pages = null,Object? tvShows = null,}) {
  return _then(_MoviesModel(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,tvShows: null == tvShows ? _self._tvShows : tvShows // ignore: cast_nullable_to_non_nullable
as List<TvShow>,
  ));
}


}


/// @nodoc
mixin _$TvShow {

@JsonKey(name: 'id') int get id;@JsonKey(name: 'name') String get name;@JsonKey(name: 'permalink') String get permalink;@JsonKey(name: 'start_date') String get startDate;@JsonKey(name: 'end_date') String? get endDate;@JsonKey(name: 'country') String get country;@JsonKey(name: 'network') String get network;@JsonKey(name: 'status') String get status;@JsonKey(name: 'image_thumbnail_path') String get imageThumbnailPath;
/// Create a copy of TvShow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TvShowCopyWith<TvShow> get copyWith => _$TvShowCopyWithImpl<TvShow>(this as TvShow, _$identity);

  /// Serializes this TvShow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TvShow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.permalink, permalink) || other.permalink == permalink)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.country, country) || other.country == country)&&(identical(other.network, network) || other.network == network)&&(identical(other.status, status) || other.status == status)&&(identical(other.imageThumbnailPath, imageThumbnailPath) || other.imageThumbnailPath == imageThumbnailPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,permalink,startDate,endDate,country,network,status,imageThumbnailPath);

@override
String toString() {
  return 'TvShow(id: $id, name: $name, permalink: $permalink, startDate: $startDate, endDate: $endDate, country: $country, network: $network, status: $status, imageThumbnailPath: $imageThumbnailPath)';
}


}

/// @nodoc
abstract mixin class $TvShowCopyWith<$Res>  {
  factory $TvShowCopyWith(TvShow value, $Res Function(TvShow) _then) = _$TvShowCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') int id,@JsonKey(name: 'name') String name,@JsonKey(name: 'permalink') String permalink,@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String? endDate,@JsonKey(name: 'country') String country,@JsonKey(name: 'network') String network,@JsonKey(name: 'status') String status,@JsonKey(name: 'image_thumbnail_path') String imageThumbnailPath
});




}
/// @nodoc
class _$TvShowCopyWithImpl<$Res>
    implements $TvShowCopyWith<$Res> {
  _$TvShowCopyWithImpl(this._self, this._then);

  final TvShow _self;
  final $Res Function(TvShow) _then;

/// Create a copy of TvShow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? permalink = null,Object? startDate = null,Object? endDate = freezed,Object? country = null,Object? network = null,Object? status = null,Object? imageThumbnailPath = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,permalink: null == permalink ? _self.permalink : permalink // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,imageThumbnailPath: null == imageThumbnailPath ? _self.imageThumbnailPath : imageThumbnailPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TvShow].
extension TvShowPatterns on TvShow {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TvShow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TvShow() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TvShow value)  $default,){
final _that = this;
switch (_that) {
case _TvShow():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TvShow value)?  $default,){
final _that = this;
switch (_that) {
case _TvShow() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'permalink')  String permalink, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'country')  String country, @JsonKey(name: 'network')  String network, @JsonKey(name: 'status')  String status, @JsonKey(name: 'image_thumbnail_path')  String imageThumbnailPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TvShow() when $default != null:
return $default(_that.id,_that.name,_that.permalink,_that.startDate,_that.endDate,_that.country,_that.network,_that.status,_that.imageThumbnailPath);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'permalink')  String permalink, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'country')  String country, @JsonKey(name: 'network')  String network, @JsonKey(name: 'status')  String status, @JsonKey(name: 'image_thumbnail_path')  String imageThumbnailPath)  $default,) {final _that = this;
switch (_that) {
case _TvShow():
return $default(_that.id,_that.name,_that.permalink,_that.startDate,_that.endDate,_that.country,_that.network,_that.status,_that.imageThumbnailPath);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  int id, @JsonKey(name: 'name')  String name, @JsonKey(name: 'permalink')  String permalink, @JsonKey(name: 'start_date')  String startDate, @JsonKey(name: 'end_date')  String? endDate, @JsonKey(name: 'country')  String country, @JsonKey(name: 'network')  String network, @JsonKey(name: 'status')  String status, @JsonKey(name: 'image_thumbnail_path')  String imageThumbnailPath)?  $default,) {final _that = this;
switch (_that) {
case _TvShow() when $default != null:
return $default(_that.id,_that.name,_that.permalink,_that.startDate,_that.endDate,_that.country,_that.network,_that.status,_that.imageThumbnailPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TvShow implements TvShow {
   _TvShow({@JsonKey(name: 'id') this.id = 0, @JsonKey(name: 'name') this.name = '', @JsonKey(name: 'permalink') this.permalink = '', @JsonKey(name: 'start_date') this.startDate = '', @JsonKey(name: 'end_date') this.endDate, @JsonKey(name: 'country') this.country = '', @JsonKey(name: 'network') this.network = '', @JsonKey(name: 'status') this.status = '', @JsonKey(name: 'image_thumbnail_path') this.imageThumbnailPath = ''});
  factory _TvShow.fromJson(Map<String, dynamic> json) => _$TvShowFromJson(json);

@override@JsonKey(name: 'id') final  int id;
@override@JsonKey(name: 'name') final  String name;
@override@JsonKey(name: 'permalink') final  String permalink;
@override@JsonKey(name: 'start_date') final  String startDate;
@override@JsonKey(name: 'end_date') final  String? endDate;
@override@JsonKey(name: 'country') final  String country;
@override@JsonKey(name: 'network') final  String network;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'image_thumbnail_path') final  String imageThumbnailPath;

/// Create a copy of TvShow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TvShowCopyWith<_TvShow> get copyWith => __$TvShowCopyWithImpl<_TvShow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TvShowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TvShow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.permalink, permalink) || other.permalink == permalink)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.country, country) || other.country == country)&&(identical(other.network, network) || other.network == network)&&(identical(other.status, status) || other.status == status)&&(identical(other.imageThumbnailPath, imageThumbnailPath) || other.imageThumbnailPath == imageThumbnailPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,permalink,startDate,endDate,country,network,status,imageThumbnailPath);

@override
String toString() {
  return 'TvShow(id: $id, name: $name, permalink: $permalink, startDate: $startDate, endDate: $endDate, country: $country, network: $network, status: $status, imageThumbnailPath: $imageThumbnailPath)';
}


}

/// @nodoc
abstract mixin class _$TvShowCopyWith<$Res> implements $TvShowCopyWith<$Res> {
  factory _$TvShowCopyWith(_TvShow value, $Res Function(_TvShow) _then) = __$TvShowCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') int id,@JsonKey(name: 'name') String name,@JsonKey(name: 'permalink') String permalink,@JsonKey(name: 'start_date') String startDate,@JsonKey(name: 'end_date') String? endDate,@JsonKey(name: 'country') String country,@JsonKey(name: 'network') String network,@JsonKey(name: 'status') String status,@JsonKey(name: 'image_thumbnail_path') String imageThumbnailPath
});




}
/// @nodoc
class __$TvShowCopyWithImpl<$Res>
    implements _$TvShowCopyWith<$Res> {
  __$TvShowCopyWithImpl(this._self, this._then);

  final _TvShow _self;
  final $Res Function(_TvShow) _then;

/// Create a copy of TvShow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? permalink = null,Object? startDate = null,Object? endDate = freezed,Object? country = null,Object? network = null,Object? status = null,Object? imageThumbnailPath = null,}) {
  return _then(_TvShow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,permalink: null == permalink ? _self.permalink : permalink // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as String,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as String?,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,imageThumbnailPath: null == imageThumbnailPath ? _self.imageThumbnailPath : imageThumbnailPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
