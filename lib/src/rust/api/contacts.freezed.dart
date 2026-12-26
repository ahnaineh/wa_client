// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contacts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Addresses {

 String get phone; String get lid;
/// Create a copy of Addresses
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressesCopyWith<Addresses> get copyWith => _$AddressesCopyWithImpl<Addresses>(this as Addresses, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Addresses&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.lid, lid) || other.lid == lid));
}


@override
int get hashCode => Object.hash(runtimeType,phone,lid);

@override
String toString() {
  return 'Addresses(phone: $phone, lid: $lid)';
}


}

/// @nodoc
abstract mixin class $AddressesCopyWith<$Res>  {
  factory $AddressesCopyWith(Addresses value, $Res Function(Addresses) _then) = _$AddressesCopyWithImpl;
@useResult
$Res call({
 String phone, String lid
});




}
/// @nodoc
class _$AddressesCopyWithImpl<$Res>
    implements $AddressesCopyWith<$Res> {
  _$AddressesCopyWithImpl(this._self, this._then);

  final Addresses _self;
  final $Res Function(Addresses) _then;

/// Create a copy of Addresses
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,Object? lid = null,}) {
  return _then(_self.copyWith(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,lid: null == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Addresses].
extension AddressesPatterns on Addresses {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Addresses value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Addresses() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Addresses value)  $default,){
final _that = this;
switch (_that) {
case _Addresses():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Addresses value)?  $default,){
final _that = this;
switch (_that) {
case _Addresses() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phone,  String lid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Addresses() when $default != null:
return $default(_that.phone,_that.lid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phone,  String lid)  $default,) {final _that = this;
switch (_that) {
case _Addresses():
return $default(_that.phone,_that.lid);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phone,  String lid)?  $default,) {final _that = this;
switch (_that) {
case _Addresses() when $default != null:
return $default(_that.phone,_that.lid);case _:
  return null;

}
}

}

/// @nodoc


class _Addresses implements Addresses {
  const _Addresses({required this.phone, required this.lid});
  

@override final  String phone;
@override final  String lid;

/// Create a copy of Addresses
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressesCopyWith<_Addresses> get copyWith => __$AddressesCopyWithImpl<_Addresses>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Addresses&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.lid, lid) || other.lid == lid));
}


@override
int get hashCode => Object.hash(runtimeType,phone,lid);

@override
String toString() {
  return 'Addresses(phone: $phone, lid: $lid)';
}


}

/// @nodoc
abstract mixin class _$AddressesCopyWith<$Res> implements $AddressesCopyWith<$Res> {
  factory _$AddressesCopyWith(_Addresses value, $Res Function(_Addresses) _then) = __$AddressesCopyWithImpl;
@override @useResult
$Res call({
 String phone, String lid
});




}
/// @nodoc
class __$AddressesCopyWithImpl<$Res>
    implements _$AddressesCopyWith<$Res> {
  __$AddressesCopyWithImpl(this._self, this._then);

  final _Addresses _self;
  final $Res Function(_Addresses) _then;

/// Create a copy of Addresses
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? lid = null,}) {
  return _then(_Addresses(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,lid: null == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Bot {

 String get id; String get persona; String? get title; String? get section;
/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BotCopyWith<Bot> get copyWith => _$BotCopyWithImpl<Bot>(this as Bot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bot&&(identical(other.id, id) || other.id == id)&&(identical(other.persona, persona) || other.persona == persona)&&(identical(other.title, title) || other.title == title)&&(identical(other.section, section) || other.section == section));
}


@override
int get hashCode => Object.hash(runtimeType,id,persona,title,section);

@override
String toString() {
  return 'Bot(id: $id, persona: $persona, title: $title, section: $section)';
}


}

/// @nodoc
abstract mixin class $BotCopyWith<$Res>  {
  factory $BotCopyWith(Bot value, $Res Function(Bot) _then) = _$BotCopyWithImpl;
@useResult
$Res call({
 String id, String persona, String? title, String? section
});




}
/// @nodoc
class _$BotCopyWithImpl<$Res>
    implements $BotCopyWith<$Res> {
  _$BotCopyWithImpl(this._self, this._then);

  final Bot _self;
  final $Res Function(Bot) _then;

/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? persona = null,Object? title = freezed,Object? section = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,persona: null == persona ? _self.persona : persona // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Bot].
extension BotPatterns on Bot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bot value)  $default,){
final _that = this;
switch (_that) {
case _Bot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bot value)?  $default,){
final _that = this;
switch (_that) {
case _Bot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String persona,  String? title,  String? section)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bot() when $default != null:
return $default(_that.id,_that.persona,_that.title,_that.section);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String persona,  String? title,  String? section)  $default,) {final _that = this;
switch (_that) {
case _Bot():
return $default(_that.id,_that.persona,_that.title,_that.section);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String persona,  String? title,  String? section)?  $default,) {final _that = this;
switch (_that) {
case _Bot() when $default != null:
return $default(_that.id,_that.persona,_that.title,_that.section);case _:
  return null;

}
}

}

/// @nodoc


class _Bot implements Bot {
  const _Bot({required this.id, required this.persona, this.title, this.section});
  

@override final  String id;
@override final  String persona;
@override final  String? title;
@override final  String? section;

/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BotCopyWith<_Bot> get copyWith => __$BotCopyWithImpl<_Bot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bot&&(identical(other.id, id) || other.id == id)&&(identical(other.persona, persona) || other.persona == persona)&&(identical(other.title, title) || other.title == title)&&(identical(other.section, section) || other.section == section));
}


@override
int get hashCode => Object.hash(runtimeType,id,persona,title,section);

@override
String toString() {
  return 'Bot(id: $id, persona: $persona, title: $title, section: $section)';
}


}

/// @nodoc
abstract mixin class _$BotCopyWith<$Res> implements $BotCopyWith<$Res> {
  factory _$BotCopyWith(_Bot value, $Res Function(_Bot) _then) = __$BotCopyWithImpl;
@override @useResult
$Res call({
 String id, String persona, String? title, String? section
});




}
/// @nodoc
class __$BotCopyWithImpl<$Res>
    implements _$BotCopyWith<$Res> {
  __$BotCopyWithImpl(this._self, this._then);

  final _Bot _self;
  final $Res Function(_Bot) _then;

/// Create a copy of Bot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? persona = null,Object? title = freezed,Object? section = freezed,}) {
  return _then(_Bot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,persona: null == persona ? _self.persona : persona // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$NumberCheck {

/// The address you asked about.
 String get id; bool get exists; String? get lid; bool get business; String? get username;
/// Create a copy of NumberCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NumberCheckCopyWith<NumberCheck> get copyWith => _$NumberCheckCopyWithImpl<NumberCheck>(this as NumberCheck, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NumberCheck&&(identical(other.id, id) || other.id == id)&&(identical(other.exists, exists) || other.exists == exists)&&(identical(other.lid, lid) || other.lid == lid)&&(identical(other.business, business) || other.business == business)&&(identical(other.username, username) || other.username == username));
}


@override
int get hashCode => Object.hash(runtimeType,id,exists,lid,business,username);

@override
String toString() {
  return 'NumberCheck(id: $id, exists: $exists, lid: $lid, business: $business, username: $username)';
}


}

/// @nodoc
abstract mixin class $NumberCheckCopyWith<$Res>  {
  factory $NumberCheckCopyWith(NumberCheck value, $Res Function(NumberCheck) _then) = _$NumberCheckCopyWithImpl;
@useResult
$Res call({
 String id, bool exists, String? lid, bool business, String? username
});




}
/// @nodoc
class _$NumberCheckCopyWithImpl<$Res>
    implements $NumberCheckCopyWith<$Res> {
  _$NumberCheckCopyWithImpl(this._self, this._then);

  final NumberCheck _self;
  final $Res Function(NumberCheck) _then;

/// Create a copy of NumberCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? exists = null,Object? lid = freezed,Object? business = null,Object? username = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,exists: null == exists ? _self.exists : exists // ignore: cast_nullable_to_non_nullable
as bool,lid: freezed == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String?,business: null == business ? _self.business : business // ignore: cast_nullable_to_non_nullable
as bool,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NumberCheck].
extension NumberCheckPatterns on NumberCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NumberCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NumberCheck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NumberCheck value)  $default,){
final _that = this;
switch (_that) {
case _NumberCheck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NumberCheck value)?  $default,){
final _that = this;
switch (_that) {
case _NumberCheck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  bool exists,  String? lid,  bool business,  String? username)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NumberCheck() when $default != null:
return $default(_that.id,_that.exists,_that.lid,_that.business,_that.username);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  bool exists,  String? lid,  bool business,  String? username)  $default,) {final _that = this;
switch (_that) {
case _NumberCheck():
return $default(_that.id,_that.exists,_that.lid,_that.business,_that.username);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  bool exists,  String? lid,  bool business,  String? username)?  $default,) {final _that = this;
switch (_that) {
case _NumberCheck() when $default != null:
return $default(_that.id,_that.exists,_that.lid,_that.business,_that.username);case _:
  return null;

}
}

}

/// @nodoc


class _NumberCheck implements NumberCheck {
  const _NumberCheck({required this.id, required this.exists, this.lid, required this.business, this.username});
  

/// The address you asked about.
@override final  String id;
@override final  bool exists;
@override final  String? lid;
@override final  bool business;
@override final  String? username;

/// Create a copy of NumberCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NumberCheckCopyWith<_NumberCheck> get copyWith => __$NumberCheckCopyWithImpl<_NumberCheck>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NumberCheck&&(identical(other.id, id) || other.id == id)&&(identical(other.exists, exists) || other.exists == exists)&&(identical(other.lid, lid) || other.lid == lid)&&(identical(other.business, business) || other.business == business)&&(identical(other.username, username) || other.username == username));
}


@override
int get hashCode => Object.hash(runtimeType,id,exists,lid,business,username);

@override
String toString() {
  return 'NumberCheck(id: $id, exists: $exists, lid: $lid, business: $business, username: $username)';
}


}

/// @nodoc
abstract mixin class _$NumberCheckCopyWith<$Res> implements $NumberCheckCopyWith<$Res> {
  factory _$NumberCheckCopyWith(_NumberCheck value, $Res Function(_NumberCheck) _then) = __$NumberCheckCopyWithImpl;
@override @useResult
$Res call({
 String id, bool exists, String? lid, bool business, String? username
});




}
/// @nodoc
class __$NumberCheckCopyWithImpl<$Res>
    implements _$NumberCheckCopyWith<$Res> {
  __$NumberCheckCopyWithImpl(this._self, this._then);

  final _NumberCheck _self;
  final $Res Function(_NumberCheck) _then;

/// Create a copy of NumberCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? exists = null,Object? lid = freezed,Object? business = null,Object? username = freezed,}) {
  return _then(_NumberCheck(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,exists: null == exists ? _self.exists : exists // ignore: cast_nullable_to_non_nullable
as bool,lid: freezed == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String?,business: null == business ? _self.business : business // ignore: cast_nullable_to_non_nullable
as bool,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$PersonInfo {

 String get id; String? get phone; String? get lid; String? get username;/// The "about" text, if their privacy settings show it to you.
 String? get about;/// Changes when the picture does.
 String? get pictureId; bool get business;/// The ids of their devices; 0 is the phone.
 Uint16List get devices;
/// Create a copy of PersonInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonInfoCopyWith<PersonInfo> get copyWith => _$PersonInfoCopyWithImpl<PersonInfo>(this as PersonInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.lid, lid) || other.lid == lid)&&(identical(other.username, username) || other.username == username)&&(identical(other.about, about) || other.about == about)&&(identical(other.pictureId, pictureId) || other.pictureId == pictureId)&&(identical(other.business, business) || other.business == business)&&const DeepCollectionEquality().equals(other.devices, devices));
}


@override
int get hashCode => Object.hash(runtimeType,id,phone,lid,username,about,pictureId,business,const DeepCollectionEquality().hash(devices));

@override
String toString() {
  return 'PersonInfo(id: $id, phone: $phone, lid: $lid, username: $username, about: $about, pictureId: $pictureId, business: $business, devices: $devices)';
}


}

/// @nodoc
abstract mixin class $PersonInfoCopyWith<$Res>  {
  factory $PersonInfoCopyWith(PersonInfo value, $Res Function(PersonInfo) _then) = _$PersonInfoCopyWithImpl;
@useResult
$Res call({
 String id, String? phone, String? lid, String? username, String? about, String? pictureId, bool business, Uint16List devices
});




}
/// @nodoc
class _$PersonInfoCopyWithImpl<$Res>
    implements $PersonInfoCopyWith<$Res> {
  _$PersonInfoCopyWithImpl(this._self, this._then);

  final PersonInfo _self;
  final $Res Function(PersonInfo) _then;

/// Create a copy of PersonInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? phone = freezed,Object? lid = freezed,Object? username = freezed,Object? about = freezed,Object? pictureId = freezed,Object? business = null,Object? devices = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,lid: freezed == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,about: freezed == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String?,pictureId: freezed == pictureId ? _self.pictureId : pictureId // ignore: cast_nullable_to_non_nullable
as String?,business: null == business ? _self.business : business // ignore: cast_nullable_to_non_nullable
as bool,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as Uint16List,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonInfo].
extension PersonInfoPatterns on PersonInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonInfo value)  $default,){
final _that = this;
switch (_that) {
case _PersonInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonInfo value)?  $default,){
final _that = this;
switch (_that) {
case _PersonInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? phone,  String? lid,  String? username,  String? about,  String? pictureId,  bool business,  Uint16List devices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonInfo() when $default != null:
return $default(_that.id,_that.phone,_that.lid,_that.username,_that.about,_that.pictureId,_that.business,_that.devices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? phone,  String? lid,  String? username,  String? about,  String? pictureId,  bool business,  Uint16List devices)  $default,) {final _that = this;
switch (_that) {
case _PersonInfo():
return $default(_that.id,_that.phone,_that.lid,_that.username,_that.about,_that.pictureId,_that.business,_that.devices);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? phone,  String? lid,  String? username,  String? about,  String? pictureId,  bool business,  Uint16List devices)?  $default,) {final _that = this;
switch (_that) {
case _PersonInfo() when $default != null:
return $default(_that.id,_that.phone,_that.lid,_that.username,_that.about,_that.pictureId,_that.business,_that.devices);case _:
  return null;

}
}

}

/// @nodoc


class _PersonInfo implements PersonInfo {
  const _PersonInfo({required this.id, this.phone, this.lid, this.username, this.about, this.pictureId, required this.business, required this.devices});
  

@override final  String id;
@override final  String? phone;
@override final  String? lid;
@override final  String? username;
/// The "about" text, if their privacy settings show it to you.
@override final  String? about;
/// Changes when the picture does.
@override final  String? pictureId;
@override final  bool business;
/// The ids of their devices; 0 is the phone.
@override final  Uint16List devices;

/// Create a copy of PersonInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonInfoCopyWith<_PersonInfo> get copyWith => __$PersonInfoCopyWithImpl<_PersonInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.lid, lid) || other.lid == lid)&&(identical(other.username, username) || other.username == username)&&(identical(other.about, about) || other.about == about)&&(identical(other.pictureId, pictureId) || other.pictureId == pictureId)&&(identical(other.business, business) || other.business == business)&&const DeepCollectionEquality().equals(other.devices, devices));
}


@override
int get hashCode => Object.hash(runtimeType,id,phone,lid,username,about,pictureId,business,const DeepCollectionEquality().hash(devices));

@override
String toString() {
  return 'PersonInfo(id: $id, phone: $phone, lid: $lid, username: $username, about: $about, pictureId: $pictureId, business: $business, devices: $devices)';
}


}

/// @nodoc
abstract mixin class _$PersonInfoCopyWith<$Res> implements $PersonInfoCopyWith<$Res> {
  factory _$PersonInfoCopyWith(_PersonInfo value, $Res Function(_PersonInfo) _then) = __$PersonInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String? phone, String? lid, String? username, String? about, String? pictureId, bool business, Uint16List devices
});




}
/// @nodoc
class __$PersonInfoCopyWithImpl<$Res>
    implements _$PersonInfoCopyWith<$Res> {
  __$PersonInfoCopyWithImpl(this._self, this._then);

  final _PersonInfo _self;
  final $Res Function(_PersonInfo) _then;

/// Create a copy of PersonInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? phone = freezed,Object? lid = freezed,Object? username = freezed,Object? about = freezed,Object? pictureId = freezed,Object? business = null,Object? devices = null,}) {
  return _then(_PersonInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,lid: freezed == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,about: freezed == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String?,pictureId: freezed == pictureId ? _self.pictureId : pictureId // ignore: cast_nullable_to_non_nullable
as String?,business: null == business ? _self.business : business // ignore: cast_nullable_to_non_nullable
as bool,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as Uint16List,
  ));
}


}

/// @nodoc
mixin _$Picture {

/// Changes when the picture does.
 String get id;/// A JPEG; the address expires after a while.
 String get url;
/// Create a copy of Picture
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PictureCopyWith<Picture> get copyWith => _$PictureCopyWithImpl<Picture>(this as Picture, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Picture&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode => Object.hash(runtimeType,id,url);

@override
String toString() {
  return 'Picture(id: $id, url: $url)';
}


}

/// @nodoc
abstract mixin class $PictureCopyWith<$Res>  {
  factory $PictureCopyWith(Picture value, $Res Function(Picture) _then) = _$PictureCopyWithImpl;
@useResult
$Res call({
 String id, String url
});




}
/// @nodoc
class _$PictureCopyWithImpl<$Res>
    implements $PictureCopyWith<$Res> {
  _$PictureCopyWithImpl(this._self, this._then);

  final Picture _self;
  final $Res Function(Picture) _then;

/// Create a copy of Picture
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Picture].
extension PicturePatterns on Picture {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Picture value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Picture() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Picture value)  $default,){
final _that = this;
switch (_that) {
case _Picture():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Picture value)?  $default,){
final _that = this;
switch (_that) {
case _Picture() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Picture() when $default != null:
return $default(_that.id,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String url)  $default,) {final _that = this;
switch (_that) {
case _Picture():
return $default(_that.id,_that.url);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String url)?  $default,) {final _that = this;
switch (_that) {
case _Picture() when $default != null:
return $default(_that.id,_that.url);case _:
  return null;

}
}

}

/// @nodoc


class _Picture implements Picture {
  const _Picture({required this.id, required this.url});
  

/// Changes when the picture does.
@override final  String id;
/// A JPEG; the address expires after a while.
@override final  String url;

/// Create a copy of Picture
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PictureCopyWith<_Picture> get copyWith => __$PictureCopyWithImpl<_Picture>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Picture&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode => Object.hash(runtimeType,id,url);

@override
String toString() {
  return 'Picture(id: $id, url: $url)';
}


}

/// @nodoc
abstract mixin class _$PictureCopyWith<$Res> implements $PictureCopyWith<$Res> {
  factory _$PictureCopyWith(_Picture value, $Res Function(_Picture) _then) = __$PictureCopyWithImpl;
@override @useResult
$Res call({
 String id, String url
});




}
/// @nodoc
class __$PictureCopyWithImpl<$Res>
    implements _$PictureCopyWith<$Res> {
  __$PictureCopyWithImpl(this._self, this._then);

  final _Picture _self;
  final $Res Function(_Picture) _then;

/// Create a copy of Picture
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,}) {
  return _then(_Picture(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
