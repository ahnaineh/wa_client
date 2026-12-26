// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channels.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Channel {

 String get id; String get name; String? get description; int get followers; bool get verified; String? get pictureUrl;/// The link to share.
 String? get link; ChannelRole? get role; DateTime? get created; bool get muted;/// WhatsApp took the channel down, at least in your country.
 bool get suspended;
/// Create a copy of Channel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelCopyWith<Channel> get copyWith => _$ChannelCopyWithImpl<Channel>(this as Channel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Channel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.followers, followers) || other.followers == followers)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.pictureUrl, pictureUrl) || other.pictureUrl == pictureUrl)&&(identical(other.link, link) || other.link == link)&&(identical(other.role, role) || other.role == role)&&(identical(other.created, created) || other.created == created)&&(identical(other.muted, muted) || other.muted == muted)&&(identical(other.suspended, suspended) || other.suspended == suspended));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,followers,verified,pictureUrl,link,role,created,muted,suspended);

@override
String toString() {
  return 'Channel(id: $id, name: $name, description: $description, followers: $followers, verified: $verified, pictureUrl: $pictureUrl, link: $link, role: $role, created: $created, muted: $muted, suspended: $suspended)';
}


}

/// @nodoc
abstract mixin class $ChannelCopyWith<$Res>  {
  factory $ChannelCopyWith(Channel value, $Res Function(Channel) _then) = _$ChannelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, int followers, bool verified, String? pictureUrl, String? link, ChannelRole? role, DateTime? created, bool muted, bool suspended
});




}
/// @nodoc
class _$ChannelCopyWithImpl<$Res>
    implements $ChannelCopyWith<$Res> {
  _$ChannelCopyWithImpl(this._self, this._then);

  final Channel _self;
  final $Res Function(Channel) _then;

/// Create a copy of Channel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? followers = null,Object? verified = null,Object? pictureUrl = freezed,Object? link = freezed,Object? role = freezed,Object? created = freezed,Object? muted = null,Object? suspended = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,followers: null == followers ? _self.followers : followers // ignore: cast_nullable_to_non_nullable
as int,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,pictureUrl: freezed == pictureUrl ? _self.pictureUrl : pictureUrl // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ChannelRole?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as DateTime?,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Channel].
extension ChannelPatterns on Channel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Channel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Channel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Channel value)  $default,){
final _that = this;
switch (_that) {
case _Channel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Channel value)?  $default,){
final _that = this;
switch (_that) {
case _Channel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  int followers,  bool verified,  String? pictureUrl,  String? link,  ChannelRole? role,  DateTime? created,  bool muted,  bool suspended)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Channel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.followers,_that.verified,_that.pictureUrl,_that.link,_that.role,_that.created,_that.muted,_that.suspended);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  int followers,  bool verified,  String? pictureUrl,  String? link,  ChannelRole? role,  DateTime? created,  bool muted,  bool suspended)  $default,) {final _that = this;
switch (_that) {
case _Channel():
return $default(_that.id,_that.name,_that.description,_that.followers,_that.verified,_that.pictureUrl,_that.link,_that.role,_that.created,_that.muted,_that.suspended);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  int followers,  bool verified,  String? pictureUrl,  String? link,  ChannelRole? role,  DateTime? created,  bool muted,  bool suspended)?  $default,) {final _that = this;
switch (_that) {
case _Channel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.followers,_that.verified,_that.pictureUrl,_that.link,_that.role,_that.created,_that.muted,_that.suspended);case _:
  return null;

}
}

}

/// @nodoc


class _Channel implements Channel {
  const _Channel({required this.id, required this.name, this.description, required this.followers, required this.verified, this.pictureUrl, this.link, this.role, this.created, required this.muted, required this.suspended});
  

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  int followers;
@override final  bool verified;
@override final  String? pictureUrl;
/// The link to share.
@override final  String? link;
@override final  ChannelRole? role;
@override final  DateTime? created;
@override final  bool muted;
/// WhatsApp took the channel down, at least in your country.
@override final  bool suspended;

/// Create a copy of Channel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelCopyWith<_Channel> get copyWith => __$ChannelCopyWithImpl<_Channel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Channel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.followers, followers) || other.followers == followers)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.pictureUrl, pictureUrl) || other.pictureUrl == pictureUrl)&&(identical(other.link, link) || other.link == link)&&(identical(other.role, role) || other.role == role)&&(identical(other.created, created) || other.created == created)&&(identical(other.muted, muted) || other.muted == muted)&&(identical(other.suspended, suspended) || other.suspended == suspended));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,followers,verified,pictureUrl,link,role,created,muted,suspended);

@override
String toString() {
  return 'Channel(id: $id, name: $name, description: $description, followers: $followers, verified: $verified, pictureUrl: $pictureUrl, link: $link, role: $role, created: $created, muted: $muted, suspended: $suspended)';
}


}

/// @nodoc
abstract mixin class _$ChannelCopyWith<$Res> implements $ChannelCopyWith<$Res> {
  factory _$ChannelCopyWith(_Channel value, $Res Function(_Channel) _then) = __$ChannelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, int followers, bool verified, String? pictureUrl, String? link, ChannelRole? role, DateTime? created, bool muted, bool suspended
});




}
/// @nodoc
class __$ChannelCopyWithImpl<$Res>
    implements _$ChannelCopyWith<$Res> {
  __$ChannelCopyWithImpl(this._self, this._then);

  final _Channel _self;
  final $Res Function(_Channel) _then;

/// Create a copy of Channel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? followers = null,Object? verified = null,Object? pictureUrl = freezed,Object? link = freezed,Object? role = freezed,Object? created = freezed,Object? muted = null,Object? suspended = null,}) {
  return _then(_Channel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,followers: null == followers ? _self.followers : followers // ignore: cast_nullable_to_non_nullable
as int,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,pictureUrl: freezed == pictureUrl ? _self.pictureUrl : pictureUrl // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ChannelRole?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as DateTime?,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ChannelFollower {

 String get id; String? get phone; String? get name; ChannelRole? get role; DateTime? get since;
/// Create a copy of ChannelFollower
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelFollowerCopyWith<ChannelFollower> get copyWith => _$ChannelFollowerCopyWithImpl<ChannelFollower>(this as ChannelFollower, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelFollower&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.since, since) || other.since == since));
}


@override
int get hashCode => Object.hash(runtimeType,id,phone,name,role,since);

@override
String toString() {
  return 'ChannelFollower(id: $id, phone: $phone, name: $name, role: $role, since: $since)';
}


}

/// @nodoc
abstract mixin class $ChannelFollowerCopyWith<$Res>  {
  factory $ChannelFollowerCopyWith(ChannelFollower value, $Res Function(ChannelFollower) _then) = _$ChannelFollowerCopyWithImpl;
@useResult
$Res call({
 String id, String? phone, String? name, ChannelRole? role, DateTime? since
});




}
/// @nodoc
class _$ChannelFollowerCopyWithImpl<$Res>
    implements $ChannelFollowerCopyWith<$Res> {
  _$ChannelFollowerCopyWithImpl(this._self, this._then);

  final ChannelFollower _self;
  final $Res Function(ChannelFollower) _then;

/// Create a copy of ChannelFollower
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? phone = freezed,Object? name = freezed,Object? role = freezed,Object? since = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ChannelRole?,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelFollower].
extension ChannelFollowerPatterns on ChannelFollower {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelFollower value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelFollower() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelFollower value)  $default,){
final _that = this;
switch (_that) {
case _ChannelFollower():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelFollower value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelFollower() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? phone,  String? name,  ChannelRole? role,  DateTime? since)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelFollower() when $default != null:
return $default(_that.id,_that.phone,_that.name,_that.role,_that.since);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? phone,  String? name,  ChannelRole? role,  DateTime? since)  $default,) {final _that = this;
switch (_that) {
case _ChannelFollower():
return $default(_that.id,_that.phone,_that.name,_that.role,_that.since);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? phone,  String? name,  ChannelRole? role,  DateTime? since)?  $default,) {final _that = this;
switch (_that) {
case _ChannelFollower() when $default != null:
return $default(_that.id,_that.phone,_that.name,_that.role,_that.since);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelFollower implements ChannelFollower {
  const _ChannelFollower({required this.id, this.phone, this.name, this.role, this.since});
  

@override final  String id;
@override final  String? phone;
@override final  String? name;
@override final  ChannelRole? role;
@override final  DateTime? since;

/// Create a copy of ChannelFollower
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelFollowerCopyWith<_ChannelFollower> get copyWith => __$ChannelFollowerCopyWithImpl<_ChannelFollower>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelFollower&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.name, name) || other.name == name)&&(identical(other.role, role) || other.role == role)&&(identical(other.since, since) || other.since == since));
}


@override
int get hashCode => Object.hash(runtimeType,id,phone,name,role,since);

@override
String toString() {
  return 'ChannelFollower(id: $id, phone: $phone, name: $name, role: $role, since: $since)';
}


}

/// @nodoc
abstract mixin class _$ChannelFollowerCopyWith<$Res> implements $ChannelFollowerCopyWith<$Res> {
  factory _$ChannelFollowerCopyWith(_ChannelFollower value, $Res Function(_ChannelFollower) _then) = __$ChannelFollowerCopyWithImpl;
@override @useResult
$Res call({
 String id, String? phone, String? name, ChannelRole? role, DateTime? since
});




}
/// @nodoc
class __$ChannelFollowerCopyWithImpl<$Res>
    implements _$ChannelFollowerCopyWith<$Res> {
  __$ChannelFollowerCopyWithImpl(this._self, this._then);

  final _ChannelFollower _self;
  final $Res Function(_ChannelFollower) _then;

/// Create a copy of ChannelFollower
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? phone = freezed,Object? name = freezed,Object? role = freezed,Object? since = freezed,}) {
  return _then(_ChannelFollower(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as ChannelRole?,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
