// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'communities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LinkFailure {

 String get group; int get code;
/// Create a copy of LinkFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkFailureCopyWith<LinkFailure> get copyWith => _$LinkFailureCopyWithImpl<LinkFailure>(this as LinkFailure, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkFailure&&(identical(other.group, group) || other.group == group)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,group,code);

@override
String toString() {
  return 'LinkFailure(group: $group, code: $code)';
}


}

/// @nodoc
abstract mixin class $LinkFailureCopyWith<$Res>  {
  factory $LinkFailureCopyWith(LinkFailure value, $Res Function(LinkFailure) _then) = _$LinkFailureCopyWithImpl;
@useResult
$Res call({
 String group, int code
});




}
/// @nodoc
class _$LinkFailureCopyWithImpl<$Res>
    implements $LinkFailureCopyWith<$Res> {
  _$LinkFailureCopyWithImpl(this._self, this._then);

  final LinkFailure _self;
  final $Res Function(LinkFailure) _then;

/// Create a copy of LinkFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group = null,Object? code = null,}) {
  return _then(_self.copyWith(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LinkFailure].
extension LinkFailurePatterns on LinkFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LinkFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LinkFailure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LinkFailure value)  $default,){
final _that = this;
switch (_that) {
case _LinkFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LinkFailure value)?  $default,){
final _that = this;
switch (_that) {
case _LinkFailure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String group,  int code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LinkFailure() when $default != null:
return $default(_that.group,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String group,  int code)  $default,) {final _that = this;
switch (_that) {
case _LinkFailure():
return $default(_that.group,_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String group,  int code)?  $default,) {final _that = this;
switch (_that) {
case _LinkFailure() when $default != null:
return $default(_that.group,_that.code);case _:
  return null;

}
}

}

/// @nodoc


class _LinkFailure implements LinkFailure {
  const _LinkFailure({required this.group, required this.code});
  

@override final  String group;
@override final  int code;

/// Create a copy of LinkFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkFailureCopyWith<_LinkFailure> get copyWith => __$LinkFailureCopyWithImpl<_LinkFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkFailure&&(identical(other.group, group) || other.group == group)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,group,code);

@override
String toString() {
  return 'LinkFailure(group: $group, code: $code)';
}


}

/// @nodoc
abstract mixin class _$LinkFailureCopyWith<$Res> implements $LinkFailureCopyWith<$Res> {
  factory _$LinkFailureCopyWith(_LinkFailure value, $Res Function(_LinkFailure) _then) = __$LinkFailureCopyWithImpl;
@override @useResult
$Res call({
 String group, int code
});




}
/// @nodoc
class __$LinkFailureCopyWithImpl<$Res>
    implements _$LinkFailureCopyWith<$Res> {
  __$LinkFailureCopyWithImpl(this._self, this._then);

  final _LinkFailure _self;
  final $Res Function(_LinkFailure) _then;

/// Create a copy of LinkFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group = null,Object? code = null,}) {
  return _then(_LinkFailure(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
