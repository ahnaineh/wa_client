// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewChatLimit {

/// Null without a limit.
 int? get total; int? get used; DateTime? get resets;/// WhatsApp currently stops this account from writing to new people.
 bool get blocked;
/// Create a copy of NewChatLimit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewChatLimitCopyWith<NewChatLimit> get copyWith => _$NewChatLimitCopyWithImpl<NewChatLimit>(this as NewChatLimit, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewChatLimit&&(identical(other.total, total) || other.total == total)&&(identical(other.used, used) || other.used == used)&&(identical(other.resets, resets) || other.resets == resets)&&(identical(other.blocked, blocked) || other.blocked == blocked));
}


@override
int get hashCode => Object.hash(runtimeType,total,used,resets,blocked);

@override
String toString() {
  return 'NewChatLimit(total: $total, used: $used, resets: $resets, blocked: $blocked)';
}


}

/// @nodoc
abstract mixin class $NewChatLimitCopyWith<$Res>  {
  factory $NewChatLimitCopyWith(NewChatLimit value, $Res Function(NewChatLimit) _then) = _$NewChatLimitCopyWithImpl;
@useResult
$Res call({
 int? total, int? used, DateTime? resets, bool blocked
});




}
/// @nodoc
class _$NewChatLimitCopyWithImpl<$Res>
    implements $NewChatLimitCopyWith<$Res> {
  _$NewChatLimitCopyWithImpl(this._self, this._then);

  final NewChatLimit _self;
  final $Res Function(NewChatLimit) _then;

/// Create a copy of NewChatLimit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = freezed,Object? used = freezed,Object? resets = freezed,Object? blocked = null,}) {
  return _then(_self.copyWith(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,used: freezed == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int?,resets: freezed == resets ? _self.resets : resets // ignore: cast_nullable_to_non_nullable
as DateTime?,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NewChatLimit].
extension NewChatLimitPatterns on NewChatLimit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewChatLimit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewChatLimit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewChatLimit value)  $default,){
final _that = this;
switch (_that) {
case _NewChatLimit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewChatLimit value)?  $default,){
final _that = this;
switch (_that) {
case _NewChatLimit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? total,  int? used,  DateTime? resets,  bool blocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewChatLimit() when $default != null:
return $default(_that.total,_that.used,_that.resets,_that.blocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? total,  int? used,  DateTime? resets,  bool blocked)  $default,) {final _that = this;
switch (_that) {
case _NewChatLimit():
return $default(_that.total,_that.used,_that.resets,_that.blocked);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? total,  int? used,  DateTime? resets,  bool blocked)?  $default,) {final _that = this;
switch (_that) {
case _NewChatLimit() when $default != null:
return $default(_that.total,_that.used,_that.resets,_that.blocked);case _:
  return null;

}
}

}

/// @nodoc


class _NewChatLimit implements NewChatLimit {
  const _NewChatLimit({this.total, this.used, this.resets, required this.blocked});
  

/// Null without a limit.
@override final  int? total;
@override final  int? used;
@override final  DateTime? resets;
/// WhatsApp currently stops this account from writing to new people.
@override final  bool blocked;

/// Create a copy of NewChatLimit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewChatLimitCopyWith<_NewChatLimit> get copyWith => __$NewChatLimitCopyWithImpl<_NewChatLimit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewChatLimit&&(identical(other.total, total) || other.total == total)&&(identical(other.used, used) || other.used == used)&&(identical(other.resets, resets) || other.resets == resets)&&(identical(other.blocked, blocked) || other.blocked == blocked));
}


@override
int get hashCode => Object.hash(runtimeType,total,used,resets,blocked);

@override
String toString() {
  return 'NewChatLimit(total: $total, used: $used, resets: $resets, blocked: $blocked)';
}


}

/// @nodoc
abstract mixin class _$NewChatLimitCopyWith<$Res> implements $NewChatLimitCopyWith<$Res> {
  factory _$NewChatLimitCopyWith(_NewChatLimit value, $Res Function(_NewChatLimit) _then) = __$NewChatLimitCopyWithImpl;
@override @useResult
$Res call({
 int? total, int? used, DateTime? resets, bool blocked
});




}
/// @nodoc
class __$NewChatLimitCopyWithImpl<$Res>
    implements _$NewChatLimitCopyWith<$Res> {
  __$NewChatLimitCopyWithImpl(this._self, this._then);

  final _NewChatLimit _self;
  final $Res Function(_NewChatLimit) _then;

/// Create a copy of NewChatLimit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = freezed,Object? used = freezed,Object? resets = freezed,Object? blocked = null,}) {
  return _then(_NewChatLimit(
total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,used: freezed == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as int?,resets: freezed == resets ? _self.resets : resets // ignore: cast_nullable_to_non_nullable
as DateTime?,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$Privacy {

 PrivacySetting get setting; PrivacyChoice get choice;
/// Create a copy of Privacy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrivacyCopyWith<Privacy> get copyWith => _$PrivacyCopyWithImpl<Privacy>(this as Privacy, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Privacy&&(identical(other.setting, setting) || other.setting == setting)&&(identical(other.choice, choice) || other.choice == choice));
}


@override
int get hashCode => Object.hash(runtimeType,setting,choice);

@override
String toString() {
  return 'Privacy(setting: $setting, choice: $choice)';
}


}

/// @nodoc
abstract mixin class $PrivacyCopyWith<$Res>  {
  factory $PrivacyCopyWith(Privacy value, $Res Function(Privacy) _then) = _$PrivacyCopyWithImpl;
@useResult
$Res call({
 PrivacySetting setting, PrivacyChoice choice
});




}
/// @nodoc
class _$PrivacyCopyWithImpl<$Res>
    implements $PrivacyCopyWith<$Res> {
  _$PrivacyCopyWithImpl(this._self, this._then);

  final Privacy _self;
  final $Res Function(Privacy) _then;

/// Create a copy of Privacy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? setting = null,Object? choice = null,}) {
  return _then(_self.copyWith(
setting: null == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as PrivacySetting,choice: null == choice ? _self.choice : choice // ignore: cast_nullable_to_non_nullable
as PrivacyChoice,
  ));
}

}


/// Adds pattern-matching-related methods to [Privacy].
extension PrivacyPatterns on Privacy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Privacy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Privacy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Privacy value)  $default,){
final _that = this;
switch (_that) {
case _Privacy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Privacy value)?  $default,){
final _that = this;
switch (_that) {
case _Privacy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PrivacySetting setting,  PrivacyChoice choice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Privacy() when $default != null:
return $default(_that.setting,_that.choice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PrivacySetting setting,  PrivacyChoice choice)  $default,) {final _that = this;
switch (_that) {
case _Privacy():
return $default(_that.setting,_that.choice);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PrivacySetting setting,  PrivacyChoice choice)?  $default,) {final _that = this;
switch (_that) {
case _Privacy() when $default != null:
return $default(_that.setting,_that.choice);case _:
  return null;

}
}

}

/// @nodoc


class _Privacy implements Privacy {
  const _Privacy({required this.setting, required this.choice});
  

@override final  PrivacySetting setting;
@override final  PrivacyChoice choice;

/// Create a copy of Privacy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrivacyCopyWith<_Privacy> get copyWith => __$PrivacyCopyWithImpl<_Privacy>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Privacy&&(identical(other.setting, setting) || other.setting == setting)&&(identical(other.choice, choice) || other.choice == choice));
}


@override
int get hashCode => Object.hash(runtimeType,setting,choice);

@override
String toString() {
  return 'Privacy(setting: $setting, choice: $choice)';
}


}

/// @nodoc
abstract mixin class _$PrivacyCopyWith<$Res> implements $PrivacyCopyWith<$Res> {
  factory _$PrivacyCopyWith(_Privacy value, $Res Function(_Privacy) _then) = __$PrivacyCopyWithImpl;
@override @useResult
$Res call({
 PrivacySetting setting, PrivacyChoice choice
});




}
/// @nodoc
class __$PrivacyCopyWithImpl<$Res>
    implements _$PrivacyCopyWith<$Res> {
  __$PrivacyCopyWithImpl(this._self, this._then);

  final _Privacy _self;
  final $Res Function(_Privacy) _then;

/// Create a copy of Privacy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? setting = null,Object? choice = null,}) {
  return _then(_Privacy(
setting: null == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as PrivacySetting,choice: null == choice ? _self.choice : choice // ignore: cast_nullable_to_non_nullable
as PrivacyChoice,
  ));
}


}

// dart format on
