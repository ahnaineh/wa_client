// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatusPrivacy {

 StatusAudience get audience; List<String> get people;
/// Create a copy of StatusPrivacy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusPrivacyCopyWith<StatusPrivacy> get copyWith => _$StatusPrivacyCopyWithImpl<StatusPrivacy>(this as StatusPrivacy, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusPrivacy&&(identical(other.audience, audience) || other.audience == audience)&&const DeepCollectionEquality().equals(other.people, people));
}


@override
int get hashCode => Object.hash(runtimeType,audience,const DeepCollectionEquality().hash(people));

@override
String toString() {
  return 'StatusPrivacy(audience: $audience, people: $people)';
}


}

/// @nodoc
abstract mixin class $StatusPrivacyCopyWith<$Res>  {
  factory $StatusPrivacyCopyWith(StatusPrivacy value, $Res Function(StatusPrivacy) _then) = _$StatusPrivacyCopyWithImpl;
@useResult
$Res call({
 StatusAudience audience, List<String> people
});




}
/// @nodoc
class _$StatusPrivacyCopyWithImpl<$Res>
    implements $StatusPrivacyCopyWith<$Res> {
  _$StatusPrivacyCopyWithImpl(this._self, this._then);

  final StatusPrivacy _self;
  final $Res Function(StatusPrivacy) _then;

/// Create a copy of StatusPrivacy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? audience = null,Object? people = null,}) {
  return _then(_self.copyWith(
audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as StatusAudience,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusPrivacy].
extension StatusPrivacyPatterns on StatusPrivacy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusPrivacy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusPrivacy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusPrivacy value)  $default,){
final _that = this;
switch (_that) {
case _StatusPrivacy():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusPrivacy value)?  $default,){
final _that = this;
switch (_that) {
case _StatusPrivacy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatusAudience audience,  List<String> people)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatusPrivacy() when $default != null:
return $default(_that.audience,_that.people);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatusAudience audience,  List<String> people)  $default,) {final _that = this;
switch (_that) {
case _StatusPrivacy():
return $default(_that.audience,_that.people);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatusAudience audience,  List<String> people)?  $default,) {final _that = this;
switch (_that) {
case _StatusPrivacy() when $default != null:
return $default(_that.audience,_that.people);case _:
  return null;

}
}

}

/// @nodoc


class _StatusPrivacy implements StatusPrivacy {
  const _StatusPrivacy({required this.audience, required final  List<String> people}): _people = people;
  

@override final  StatusAudience audience;
 final  List<String> _people;
@override List<String> get people {
  if (_people is EqualUnmodifiableListView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_people);
}


/// Create a copy of StatusPrivacy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusPrivacyCopyWith<_StatusPrivacy> get copyWith => __$StatusPrivacyCopyWithImpl<_StatusPrivacy>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusPrivacy&&(identical(other.audience, audience) || other.audience == audience)&&const DeepCollectionEquality().equals(other._people, _people));
}


@override
int get hashCode => Object.hash(runtimeType,audience,const DeepCollectionEquality().hash(_people));

@override
String toString() {
  return 'StatusPrivacy(audience: $audience, people: $people)';
}


}

/// @nodoc
abstract mixin class _$StatusPrivacyCopyWith<$Res> implements $StatusPrivacyCopyWith<$Res> {
  factory _$StatusPrivacyCopyWith(_StatusPrivacy value, $Res Function(_StatusPrivacy) _then) = __$StatusPrivacyCopyWithImpl;
@override @useResult
$Res call({
 StatusAudience audience, List<String> people
});




}
/// @nodoc
class __$StatusPrivacyCopyWithImpl<$Res>
    implements _$StatusPrivacyCopyWith<$Res> {
  __$StatusPrivacyCopyWithImpl(this._self, this._then);

  final _StatusPrivacy _self;
  final $Res Function(_StatusPrivacy) _then;

/// Create a copy of StatusPrivacy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? audience = null,Object? people = null,}) {
  return _then(_StatusPrivacy(
audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as StatusAudience,people: null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
