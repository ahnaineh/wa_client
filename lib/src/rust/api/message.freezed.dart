// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Button {

 String get id; String get text;
/// Create a copy of Button
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ButtonCopyWith<Button> get copyWith => _$ButtonCopyWithImpl<Button>(this as Button, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Button&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,id,text);

@override
String toString() {
  return 'Button(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class $ButtonCopyWith<$Res>  {
  factory $ButtonCopyWith(Button value, $Res Function(Button) _then) = _$ButtonCopyWithImpl;
@useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class _$ButtonCopyWithImpl<$Res>
    implements $ButtonCopyWith<$Res> {
  _$ButtonCopyWithImpl(this._self, this._then);

  final Button _self;
  final $Res Function(Button) _then;

/// Create a copy of Button
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Button].
extension ButtonPatterns on Button {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Button value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Button() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Button value)  $default,){
final _that = this;
switch (_that) {
case _Button():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Button value)?  $default,){
final _that = this;
switch (_that) {
case _Button() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Button() when $default != null:
return $default(_that.id,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text)  $default,) {final _that = this;
switch (_that) {
case _Button():
return $default(_that.id,_that.text);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text)?  $default,) {final _that = this;
switch (_that) {
case _Button() when $default != null:
return $default(_that.id,_that.text);case _:
  return null;

}
}

}

/// @nodoc


class _Button implements Button {
  const _Button({required this.id, required this.text});
  

@override final  String id;
@override final  String text;

/// Create a copy of Button
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ButtonCopyWith<_Button> get copyWith => __$ButtonCopyWithImpl<_Button>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Button&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,id,text);

@override
String toString() {
  return 'Button(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class _$ButtonCopyWith<$Res> implements $ButtonCopyWith<$Res> {
  factory _$ButtonCopyWith(_Button value, $Res Function(_Button) _then) = __$ButtonCopyWithImpl;
@override @useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class __$ButtonCopyWithImpl<$Res>
    implements _$ButtonCopyWith<$Res> {
  __$ButtonCopyWithImpl(this._self, this._then);

  final _Button _self;
  final $Res Function(_Button) _then;

/// Create a copy of Button
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,}) {
  return _then(_Button(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CalendarEvent {

 String get name; String? get description; DateTime? get start; DateTime? get end; Location? get location; String? get joinLink; bool get cancelled; bool get extraGuestsAllowed;
/// Create a copy of CalendarEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarEventCopyWith<CalendarEvent> get copyWith => _$CalendarEventCopyWithImpl<CalendarEvent>(this as CalendarEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarEvent&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.location, location) || other.location == location)&&(identical(other.joinLink, joinLink) || other.joinLink == joinLink)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.extraGuestsAllowed, extraGuestsAllowed) || other.extraGuestsAllowed == extraGuestsAllowed));
}


@override
int get hashCode => Object.hash(runtimeType,name,description,start,end,location,joinLink,cancelled,extraGuestsAllowed);

@override
String toString() {
  return 'CalendarEvent(name: $name, description: $description, start: $start, end: $end, location: $location, joinLink: $joinLink, cancelled: $cancelled, extraGuestsAllowed: $extraGuestsAllowed)';
}


}

/// @nodoc
abstract mixin class $CalendarEventCopyWith<$Res>  {
  factory $CalendarEventCopyWith(CalendarEvent value, $Res Function(CalendarEvent) _then) = _$CalendarEventCopyWithImpl;
@useResult
$Res call({
 String name, String? description, DateTime? start, DateTime? end, Location? location, String? joinLink, bool cancelled, bool extraGuestsAllowed
});




}
/// @nodoc
class _$CalendarEventCopyWithImpl<$Res>
    implements $CalendarEventCopyWith<$Res> {
  _$CalendarEventCopyWithImpl(this._self, this._then);

  final CalendarEvent _self;
  final $Res Function(CalendarEvent) _then;

/// Create a copy of CalendarEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? start = freezed,Object? end = freezed,Object? location = freezed,Object? joinLink = freezed,Object? cancelled = null,Object? extraGuestsAllowed = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as Location?,joinLink: freezed == joinLink ? _self.joinLink : joinLink // ignore: cast_nullable_to_non_nullable
as String?,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,extraGuestsAllowed: null == extraGuestsAllowed ? _self.extraGuestsAllowed : extraGuestsAllowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CalendarEvent].
extension CalendarEventPatterns on CalendarEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarEvent value)  $default,){
final _that = this;
switch (_that) {
case _CalendarEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarEvent value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  DateTime? start,  DateTime? end,  Location? location,  String? joinLink,  bool cancelled,  bool extraGuestsAllowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarEvent() when $default != null:
return $default(_that.name,_that.description,_that.start,_that.end,_that.location,_that.joinLink,_that.cancelled,_that.extraGuestsAllowed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  DateTime? start,  DateTime? end,  Location? location,  String? joinLink,  bool cancelled,  bool extraGuestsAllowed)  $default,) {final _that = this;
switch (_that) {
case _CalendarEvent():
return $default(_that.name,_that.description,_that.start,_that.end,_that.location,_that.joinLink,_that.cancelled,_that.extraGuestsAllowed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  DateTime? start,  DateTime? end,  Location? location,  String? joinLink,  bool cancelled,  bool extraGuestsAllowed)?  $default,) {final _that = this;
switch (_that) {
case _CalendarEvent() when $default != null:
return $default(_that.name,_that.description,_that.start,_that.end,_that.location,_that.joinLink,_that.cancelled,_that.extraGuestsAllowed);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarEvent implements CalendarEvent {
  const _CalendarEvent({required this.name, this.description, this.start, this.end, this.location, this.joinLink, required this.cancelled, required this.extraGuestsAllowed});
  

@override final  String name;
@override final  String? description;
@override final  DateTime? start;
@override final  DateTime? end;
@override final  Location? location;
@override final  String? joinLink;
@override final  bool cancelled;
@override final  bool extraGuestsAllowed;

/// Create a copy of CalendarEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarEventCopyWith<_CalendarEvent> get copyWith => __$CalendarEventCopyWithImpl<_CalendarEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarEvent&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.location, location) || other.location == location)&&(identical(other.joinLink, joinLink) || other.joinLink == joinLink)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.extraGuestsAllowed, extraGuestsAllowed) || other.extraGuestsAllowed == extraGuestsAllowed));
}


@override
int get hashCode => Object.hash(runtimeType,name,description,start,end,location,joinLink,cancelled,extraGuestsAllowed);

@override
String toString() {
  return 'CalendarEvent(name: $name, description: $description, start: $start, end: $end, location: $location, joinLink: $joinLink, cancelled: $cancelled, extraGuestsAllowed: $extraGuestsAllowed)';
}


}

/// @nodoc
abstract mixin class _$CalendarEventCopyWith<$Res> implements $CalendarEventCopyWith<$Res> {
  factory _$CalendarEventCopyWith(_CalendarEvent value, $Res Function(_CalendarEvent) _then) = __$CalendarEventCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, DateTime? start, DateTime? end, Location? location, String? joinLink, bool cancelled, bool extraGuestsAllowed
});




}
/// @nodoc
class __$CalendarEventCopyWithImpl<$Res>
    implements _$CalendarEventCopyWith<$Res> {
  __$CalendarEventCopyWithImpl(this._self, this._then);

  final _CalendarEvent _self;
  final $Res Function(_CalendarEvent) _then;

/// Create a copy of CalendarEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? start = freezed,Object? end = freezed,Object? location = freezed,Object? joinLink = freezed,Object? cancelled = null,Object? extraGuestsAllowed = null,}) {
  return _then(_CalendarEvent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as Location?,joinLink: freezed == joinLink ? _self.joinLink : joinLink // ignore: cast_nullable_to_non_nullable
as String?,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,extraGuestsAllowed: null == extraGuestsAllowed ? _self.extraGuestsAllowed : extraGuestsAllowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ContactCard {

 String get name; String get vcard;
/// Create a copy of ContactCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactCardCopyWith<ContactCard> get copyWith => _$ContactCardCopyWithImpl<ContactCard>(this as ContactCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactCard&&(identical(other.name, name) || other.name == name)&&(identical(other.vcard, vcard) || other.vcard == vcard));
}


@override
int get hashCode => Object.hash(runtimeType,name,vcard);

@override
String toString() {
  return 'ContactCard(name: $name, vcard: $vcard)';
}


}

/// @nodoc
abstract mixin class $ContactCardCopyWith<$Res>  {
  factory $ContactCardCopyWith(ContactCard value, $Res Function(ContactCard) _then) = _$ContactCardCopyWithImpl;
@useResult
$Res call({
 String name, String vcard
});




}
/// @nodoc
class _$ContactCardCopyWithImpl<$Res>
    implements $ContactCardCopyWith<$Res> {
  _$ContactCardCopyWithImpl(this._self, this._then);

  final ContactCard _self;
  final $Res Function(ContactCard) _then;

/// Create a copy of ContactCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? vcard = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,vcard: null == vcard ? _self.vcard : vcard // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactCard].
extension ContactCardPatterns on ContactCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactCard value)  $default,){
final _that = this;
switch (_that) {
case _ContactCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactCard value)?  $default,){
final _that = this;
switch (_that) {
case _ContactCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String vcard)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactCard() when $default != null:
return $default(_that.name,_that.vcard);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String vcard)  $default,) {final _that = this;
switch (_that) {
case _ContactCard():
return $default(_that.name,_that.vcard);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String vcard)?  $default,) {final _that = this;
switch (_that) {
case _ContactCard() when $default != null:
return $default(_that.name,_that.vcard);case _:
  return null;

}
}

}

/// @nodoc


class _ContactCard implements ContactCard {
  const _ContactCard({required this.name, required this.vcard});
  

@override final  String name;
@override final  String vcard;

/// Create a copy of ContactCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactCardCopyWith<_ContactCard> get copyWith => __$ContactCardCopyWithImpl<_ContactCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactCard&&(identical(other.name, name) || other.name == name)&&(identical(other.vcard, vcard) || other.vcard == vcard));
}


@override
int get hashCode => Object.hash(runtimeType,name,vcard);

@override
String toString() {
  return 'ContactCard(name: $name, vcard: $vcard)';
}


}

/// @nodoc
abstract mixin class _$ContactCardCopyWith<$Res> implements $ContactCardCopyWith<$Res> {
  factory _$ContactCardCopyWith(_ContactCard value, $Res Function(_ContactCard) _then) = __$ContactCardCopyWithImpl;
@override @useResult
$Res call({
 String name, String vcard
});




}
/// @nodoc
class __$ContactCardCopyWithImpl<$Res>
    implements _$ContactCardCopyWith<$Res> {
  __$ContactCardCopyWithImpl(this._self, this._then);

  final _ContactCard _self;
  final $Res Function(_ContactCard) _then;

/// Create a copy of ContactCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? vcard = null,}) {
  return _then(_ContactCard(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,vcard: null == vcard ? _self.vcard : vcard // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MessageContent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MessageContent()';
}


}

/// @nodoc
class $MessageContentCopyWith<$Res>  {
$MessageContentCopyWith(MessageContent _, $Res Function(MessageContent) __);
}


/// Adds pattern-matching-related methods to [MessageContent].
extension MessageContentPatterns on MessageContent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MessageContent_Text value)?  text,TResult Function( MessageContent_Image value)?  image,TResult Function( MessageContent_Video value)?  video,TResult Function( MessageContent_Audio value)?  audio,TResult Function( MessageContent_Document value)?  document,TResult Function( MessageContent_Sticker value)?  sticker,TResult Function( MessageContent_StickerPack value)?  stickerPack,TResult Function( MessageContent_Location value)?  location,TResult Function( MessageContent_LiveLocation value)?  liveLocation,TResult Function( MessageContent_Contacts value)?  contacts,TResult Function( MessageContent_Poll value)?  poll,TResult Function( MessageContent_PollVote value)?  pollVote,TResult Function( MessageContent_Event value)?  event,TResult Function( MessageContent_EventReply value)?  eventReply,TResult Function( MessageContent_Reaction value)?  reaction,TResult Function( MessageContent_Edit value)?  edit,TResult Function( MessageContent_Deleted value)?  deleted,TResult Function( MessageContent_Pinned value)?  pinned,TResult Function( MessageContent_Kept value)?  kept,TResult Function( MessageContent_Album value)?  album,TResult Function( MessageContent_AlbumItem value)?  albumItem,TResult Function( MessageContent_GroupInvite value)?  groupInvite,TResult Function( MessageContent_DisappearingTimer value)?  disappearingTimer,TResult Function( MessageContent_ButtonReply value)?  buttonReply,TResult Function( MessageContent_Interactive value)?  interactive,TResult Function( MessageContent_Comment value)?  comment,TResult Function( MessageContent_Product value)?  product,TResult Function( MessageContent_Order value)?  order,TResult Function( MessageContent_CallLog value)?  callLog,TResult Function( MessageContent_Other value)?  other,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MessageContent_Text() when text != null:
return text(_that);case MessageContent_Image() when image != null:
return image(_that);case MessageContent_Video() when video != null:
return video(_that);case MessageContent_Audio() when audio != null:
return audio(_that);case MessageContent_Document() when document != null:
return document(_that);case MessageContent_Sticker() when sticker != null:
return sticker(_that);case MessageContent_StickerPack() when stickerPack != null:
return stickerPack(_that);case MessageContent_Location() when location != null:
return location(_that);case MessageContent_LiveLocation() when liveLocation != null:
return liveLocation(_that);case MessageContent_Contacts() when contacts != null:
return contacts(_that);case MessageContent_Poll() when poll != null:
return poll(_that);case MessageContent_PollVote() when pollVote != null:
return pollVote(_that);case MessageContent_Event() when event != null:
return event(_that);case MessageContent_EventReply() when eventReply != null:
return eventReply(_that);case MessageContent_Reaction() when reaction != null:
return reaction(_that);case MessageContent_Edit() when edit != null:
return edit(_that);case MessageContent_Deleted() when deleted != null:
return deleted(_that);case MessageContent_Pinned() when pinned != null:
return pinned(_that);case MessageContent_Kept() when kept != null:
return kept(_that);case MessageContent_Album() when album != null:
return album(_that);case MessageContent_AlbumItem() when albumItem != null:
return albumItem(_that);case MessageContent_GroupInvite() when groupInvite != null:
return groupInvite(_that);case MessageContent_DisappearingTimer() when disappearingTimer != null:
return disappearingTimer(_that);case MessageContent_ButtonReply() when buttonReply != null:
return buttonReply(_that);case MessageContent_Interactive() when interactive != null:
return interactive(_that);case MessageContent_Comment() when comment != null:
return comment(_that);case MessageContent_Product() when product != null:
return product(_that);case MessageContent_Order() when order != null:
return order(_that);case MessageContent_CallLog() when callLog != null:
return callLog(_that);case MessageContent_Other() when other != null:
return other(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MessageContent_Text value)  text,required TResult Function( MessageContent_Image value)  image,required TResult Function( MessageContent_Video value)  video,required TResult Function( MessageContent_Audio value)  audio,required TResult Function( MessageContent_Document value)  document,required TResult Function( MessageContent_Sticker value)  sticker,required TResult Function( MessageContent_StickerPack value)  stickerPack,required TResult Function( MessageContent_Location value)  location,required TResult Function( MessageContent_LiveLocation value)  liveLocation,required TResult Function( MessageContent_Contacts value)  contacts,required TResult Function( MessageContent_Poll value)  poll,required TResult Function( MessageContent_PollVote value)  pollVote,required TResult Function( MessageContent_Event value)  event,required TResult Function( MessageContent_EventReply value)  eventReply,required TResult Function( MessageContent_Reaction value)  reaction,required TResult Function( MessageContent_Edit value)  edit,required TResult Function( MessageContent_Deleted value)  deleted,required TResult Function( MessageContent_Pinned value)  pinned,required TResult Function( MessageContent_Kept value)  kept,required TResult Function( MessageContent_Album value)  album,required TResult Function( MessageContent_AlbumItem value)  albumItem,required TResult Function( MessageContent_GroupInvite value)  groupInvite,required TResult Function( MessageContent_DisappearingTimer value)  disappearingTimer,required TResult Function( MessageContent_ButtonReply value)  buttonReply,required TResult Function( MessageContent_Interactive value)  interactive,required TResult Function( MessageContent_Comment value)  comment,required TResult Function( MessageContent_Product value)  product,required TResult Function( MessageContent_Order value)  order,required TResult Function( MessageContent_CallLog value)  callLog,required TResult Function( MessageContent_Other value)  other,}){
final _that = this;
switch (_that) {
case MessageContent_Text():
return text(_that);case MessageContent_Image():
return image(_that);case MessageContent_Video():
return video(_that);case MessageContent_Audio():
return audio(_that);case MessageContent_Document():
return document(_that);case MessageContent_Sticker():
return sticker(_that);case MessageContent_StickerPack():
return stickerPack(_that);case MessageContent_Location():
return location(_that);case MessageContent_LiveLocation():
return liveLocation(_that);case MessageContent_Contacts():
return contacts(_that);case MessageContent_Poll():
return poll(_that);case MessageContent_PollVote():
return pollVote(_that);case MessageContent_Event():
return event(_that);case MessageContent_EventReply():
return eventReply(_that);case MessageContent_Reaction():
return reaction(_that);case MessageContent_Edit():
return edit(_that);case MessageContent_Deleted():
return deleted(_that);case MessageContent_Pinned():
return pinned(_that);case MessageContent_Kept():
return kept(_that);case MessageContent_Album():
return album(_that);case MessageContent_AlbumItem():
return albumItem(_that);case MessageContent_GroupInvite():
return groupInvite(_that);case MessageContent_DisappearingTimer():
return disappearingTimer(_that);case MessageContent_ButtonReply():
return buttonReply(_that);case MessageContent_Interactive():
return interactive(_that);case MessageContent_Comment():
return comment(_that);case MessageContent_Product():
return product(_that);case MessageContent_Order():
return order(_that);case MessageContent_CallLog():
return callLog(_that);case MessageContent_Other():
return other(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MessageContent_Text value)?  text,TResult? Function( MessageContent_Image value)?  image,TResult? Function( MessageContent_Video value)?  video,TResult? Function( MessageContent_Audio value)?  audio,TResult? Function( MessageContent_Document value)?  document,TResult? Function( MessageContent_Sticker value)?  sticker,TResult? Function( MessageContent_StickerPack value)?  stickerPack,TResult? Function( MessageContent_Location value)?  location,TResult? Function( MessageContent_LiveLocation value)?  liveLocation,TResult? Function( MessageContent_Contacts value)?  contacts,TResult? Function( MessageContent_Poll value)?  poll,TResult? Function( MessageContent_PollVote value)?  pollVote,TResult? Function( MessageContent_Event value)?  event,TResult? Function( MessageContent_EventReply value)?  eventReply,TResult? Function( MessageContent_Reaction value)?  reaction,TResult? Function( MessageContent_Edit value)?  edit,TResult? Function( MessageContent_Deleted value)?  deleted,TResult? Function( MessageContent_Pinned value)?  pinned,TResult? Function( MessageContent_Kept value)?  kept,TResult? Function( MessageContent_Album value)?  album,TResult? Function( MessageContent_AlbumItem value)?  albumItem,TResult? Function( MessageContent_GroupInvite value)?  groupInvite,TResult? Function( MessageContent_DisappearingTimer value)?  disappearingTimer,TResult? Function( MessageContent_ButtonReply value)?  buttonReply,TResult? Function( MessageContent_Interactive value)?  interactive,TResult? Function( MessageContent_Comment value)?  comment,TResult? Function( MessageContent_Product value)?  product,TResult? Function( MessageContent_Order value)?  order,TResult? Function( MessageContent_CallLog value)?  callLog,TResult? Function( MessageContent_Other value)?  other,}){
final _that = this;
switch (_that) {
case MessageContent_Text() when text != null:
return text(_that);case MessageContent_Image() when image != null:
return image(_that);case MessageContent_Video() when video != null:
return video(_that);case MessageContent_Audio() when audio != null:
return audio(_that);case MessageContent_Document() when document != null:
return document(_that);case MessageContent_Sticker() when sticker != null:
return sticker(_that);case MessageContent_StickerPack() when stickerPack != null:
return stickerPack(_that);case MessageContent_Location() when location != null:
return location(_that);case MessageContent_LiveLocation() when liveLocation != null:
return liveLocation(_that);case MessageContent_Contacts() when contacts != null:
return contacts(_that);case MessageContent_Poll() when poll != null:
return poll(_that);case MessageContent_PollVote() when pollVote != null:
return pollVote(_that);case MessageContent_Event() when event != null:
return event(_that);case MessageContent_EventReply() when eventReply != null:
return eventReply(_that);case MessageContent_Reaction() when reaction != null:
return reaction(_that);case MessageContent_Edit() when edit != null:
return edit(_that);case MessageContent_Deleted() when deleted != null:
return deleted(_that);case MessageContent_Pinned() when pinned != null:
return pinned(_that);case MessageContent_Kept() when kept != null:
return kept(_that);case MessageContent_Album() when album != null:
return album(_that);case MessageContent_AlbumItem() when albumItem != null:
return albumItem(_that);case MessageContent_GroupInvite() when groupInvite != null:
return groupInvite(_that);case MessageContent_DisappearingTimer() when disappearingTimer != null:
return disappearingTimer(_that);case MessageContent_ButtonReply() when buttonReply != null:
return buttonReply(_that);case MessageContent_Interactive() when interactive != null:
return interactive(_that);case MessageContent_Comment() when comment != null:
return comment(_that);case MessageContent_Product() when product != null:
return product(_that);case MessageContent_Order() when order != null:
return order(_that);case MessageContent_CallLog() when callLog != null:
return callLog(_that);case MessageContent_Other() when other != null:
return other(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String text,  LinkPreview? preview)?  text,TResult Function( Media media,  String? caption)?  image,TResult Function( Media media,  String? caption,  bool gif,  bool round)?  video,TResult Function( Media media,  bool voice,  Uint8List? waveform)?  audio,TResult Function( Media media,  String? fileName,  String? title,  String? caption,  int? pageCount)?  document,TResult Function( Media media,  bool animated)?  sticker,TResult Function( Media media,  String id,  String name,  String publisher)?  stickerPack,TResult Function( Location location)?  location,TResult Function( Location location,  int sequence)?  liveLocation,TResult Function( List<ContactCard> contacts)?  contacts,TResult Function( Poll poll)?  poll,TResult Function( MessageKey poll,  List<String>? optionHashes)?  pollVote,TResult Function( CalendarEvent event)?  event,TResult Function( MessageKey event,  EventReply? reply,  int extraGuests)?  eventReply,TResult Function( MessageKey target,  String emoji)?  reaction,TResult Function( MessageKey target,  MessageContent content)?  edit,TResult Function( MessageKey target)?  deleted,TResult Function( MessageKey target,  bool pinned)?  pinned,TResult Function( MessageKey target,  bool kept)?  kept,TResult Function( int images,  int videos)?  album,TResult Function( MessageKey album,  MessageContent content)?  albumItem,TResult Function( String group,  String code,  String? name,  String? caption,  DateTime? expires)?  groupInvite,TResult Function( int seconds)?  disappearingTimer,TResult Function( String id,  String text,  String? params)?  buttonReply,TResult Function( String? title,  String? body,  String? footer,  List<Button> buttons)?  interactive,TResult Function( MessageKey target,  MessageContent content)?  comment,TResult Function( Product product,  String seller,  String? text,  Media? image)?  product,TResult Function( String orderId,  String token,  String seller,  String? title,  String? text,  int itemCount,  Money? total)?  order,TResult Function( bool video,  bool missed,  int seconds)?  callLog,TResult Function( String kind)?  other,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MessageContent_Text() when text != null:
return text(_that.text,_that.preview);case MessageContent_Image() when image != null:
return image(_that.media,_that.caption);case MessageContent_Video() when video != null:
return video(_that.media,_that.caption,_that.gif,_that.round);case MessageContent_Audio() when audio != null:
return audio(_that.media,_that.voice,_that.waveform);case MessageContent_Document() when document != null:
return document(_that.media,_that.fileName,_that.title,_that.caption,_that.pageCount);case MessageContent_Sticker() when sticker != null:
return sticker(_that.media,_that.animated);case MessageContent_StickerPack() when stickerPack != null:
return stickerPack(_that.media,_that.id,_that.name,_that.publisher);case MessageContent_Location() when location != null:
return location(_that.location);case MessageContent_LiveLocation() when liveLocation != null:
return liveLocation(_that.location,_that.sequence);case MessageContent_Contacts() when contacts != null:
return contacts(_that.contacts);case MessageContent_Poll() when poll != null:
return poll(_that.poll);case MessageContent_PollVote() when pollVote != null:
return pollVote(_that.poll,_that.optionHashes);case MessageContent_Event() when event != null:
return event(_that.event);case MessageContent_EventReply() when eventReply != null:
return eventReply(_that.event,_that.reply,_that.extraGuests);case MessageContent_Reaction() when reaction != null:
return reaction(_that.target,_that.emoji);case MessageContent_Edit() when edit != null:
return edit(_that.target,_that.content);case MessageContent_Deleted() when deleted != null:
return deleted(_that.target);case MessageContent_Pinned() when pinned != null:
return pinned(_that.target,_that.pinned);case MessageContent_Kept() when kept != null:
return kept(_that.target,_that.kept);case MessageContent_Album() when album != null:
return album(_that.images,_that.videos);case MessageContent_AlbumItem() when albumItem != null:
return albumItem(_that.album,_that.content);case MessageContent_GroupInvite() when groupInvite != null:
return groupInvite(_that.group,_that.code,_that.name,_that.caption,_that.expires);case MessageContent_DisappearingTimer() when disappearingTimer != null:
return disappearingTimer(_that.seconds);case MessageContent_ButtonReply() when buttonReply != null:
return buttonReply(_that.id,_that.text,_that.params);case MessageContent_Interactive() when interactive != null:
return interactive(_that.title,_that.body,_that.footer,_that.buttons);case MessageContent_Comment() when comment != null:
return comment(_that.target,_that.content);case MessageContent_Product() when product != null:
return product(_that.product,_that.seller,_that.text,_that.image);case MessageContent_Order() when order != null:
return order(_that.orderId,_that.token,_that.seller,_that.title,_that.text,_that.itemCount,_that.total);case MessageContent_CallLog() when callLog != null:
return callLog(_that.video,_that.missed,_that.seconds);case MessageContent_Other() when other != null:
return other(_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String text,  LinkPreview? preview)  text,required TResult Function( Media media,  String? caption)  image,required TResult Function( Media media,  String? caption,  bool gif,  bool round)  video,required TResult Function( Media media,  bool voice,  Uint8List? waveform)  audio,required TResult Function( Media media,  String? fileName,  String? title,  String? caption,  int? pageCount)  document,required TResult Function( Media media,  bool animated)  sticker,required TResult Function( Media media,  String id,  String name,  String publisher)  stickerPack,required TResult Function( Location location)  location,required TResult Function( Location location,  int sequence)  liveLocation,required TResult Function( List<ContactCard> contacts)  contacts,required TResult Function( Poll poll)  poll,required TResult Function( MessageKey poll,  List<String>? optionHashes)  pollVote,required TResult Function( CalendarEvent event)  event,required TResult Function( MessageKey event,  EventReply? reply,  int extraGuests)  eventReply,required TResult Function( MessageKey target,  String emoji)  reaction,required TResult Function( MessageKey target,  MessageContent content)  edit,required TResult Function( MessageKey target)  deleted,required TResult Function( MessageKey target,  bool pinned)  pinned,required TResult Function( MessageKey target,  bool kept)  kept,required TResult Function( int images,  int videos)  album,required TResult Function( MessageKey album,  MessageContent content)  albumItem,required TResult Function( String group,  String code,  String? name,  String? caption,  DateTime? expires)  groupInvite,required TResult Function( int seconds)  disappearingTimer,required TResult Function( String id,  String text,  String? params)  buttonReply,required TResult Function( String? title,  String? body,  String? footer,  List<Button> buttons)  interactive,required TResult Function( MessageKey target,  MessageContent content)  comment,required TResult Function( Product product,  String seller,  String? text,  Media? image)  product,required TResult Function( String orderId,  String token,  String seller,  String? title,  String? text,  int itemCount,  Money? total)  order,required TResult Function( bool video,  bool missed,  int seconds)  callLog,required TResult Function( String kind)  other,}) {final _that = this;
switch (_that) {
case MessageContent_Text():
return text(_that.text,_that.preview);case MessageContent_Image():
return image(_that.media,_that.caption);case MessageContent_Video():
return video(_that.media,_that.caption,_that.gif,_that.round);case MessageContent_Audio():
return audio(_that.media,_that.voice,_that.waveform);case MessageContent_Document():
return document(_that.media,_that.fileName,_that.title,_that.caption,_that.pageCount);case MessageContent_Sticker():
return sticker(_that.media,_that.animated);case MessageContent_StickerPack():
return stickerPack(_that.media,_that.id,_that.name,_that.publisher);case MessageContent_Location():
return location(_that.location);case MessageContent_LiveLocation():
return liveLocation(_that.location,_that.sequence);case MessageContent_Contacts():
return contacts(_that.contacts);case MessageContent_Poll():
return poll(_that.poll);case MessageContent_PollVote():
return pollVote(_that.poll,_that.optionHashes);case MessageContent_Event():
return event(_that.event);case MessageContent_EventReply():
return eventReply(_that.event,_that.reply,_that.extraGuests);case MessageContent_Reaction():
return reaction(_that.target,_that.emoji);case MessageContent_Edit():
return edit(_that.target,_that.content);case MessageContent_Deleted():
return deleted(_that.target);case MessageContent_Pinned():
return pinned(_that.target,_that.pinned);case MessageContent_Kept():
return kept(_that.target,_that.kept);case MessageContent_Album():
return album(_that.images,_that.videos);case MessageContent_AlbumItem():
return albumItem(_that.album,_that.content);case MessageContent_GroupInvite():
return groupInvite(_that.group,_that.code,_that.name,_that.caption,_that.expires);case MessageContent_DisappearingTimer():
return disappearingTimer(_that.seconds);case MessageContent_ButtonReply():
return buttonReply(_that.id,_that.text,_that.params);case MessageContent_Interactive():
return interactive(_that.title,_that.body,_that.footer,_that.buttons);case MessageContent_Comment():
return comment(_that.target,_that.content);case MessageContent_Product():
return product(_that.product,_that.seller,_that.text,_that.image);case MessageContent_Order():
return order(_that.orderId,_that.token,_that.seller,_that.title,_that.text,_that.itemCount,_that.total);case MessageContent_CallLog():
return callLog(_that.video,_that.missed,_that.seconds);case MessageContent_Other():
return other(_that.kind);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String text,  LinkPreview? preview)?  text,TResult? Function( Media media,  String? caption)?  image,TResult? Function( Media media,  String? caption,  bool gif,  bool round)?  video,TResult? Function( Media media,  bool voice,  Uint8List? waveform)?  audio,TResult? Function( Media media,  String? fileName,  String? title,  String? caption,  int? pageCount)?  document,TResult? Function( Media media,  bool animated)?  sticker,TResult? Function( Media media,  String id,  String name,  String publisher)?  stickerPack,TResult? Function( Location location)?  location,TResult? Function( Location location,  int sequence)?  liveLocation,TResult? Function( List<ContactCard> contacts)?  contacts,TResult? Function( Poll poll)?  poll,TResult? Function( MessageKey poll,  List<String>? optionHashes)?  pollVote,TResult? Function( CalendarEvent event)?  event,TResult? Function( MessageKey event,  EventReply? reply,  int extraGuests)?  eventReply,TResult? Function( MessageKey target,  String emoji)?  reaction,TResult? Function( MessageKey target,  MessageContent content)?  edit,TResult? Function( MessageKey target)?  deleted,TResult? Function( MessageKey target,  bool pinned)?  pinned,TResult? Function( MessageKey target,  bool kept)?  kept,TResult? Function( int images,  int videos)?  album,TResult? Function( MessageKey album,  MessageContent content)?  albumItem,TResult? Function( String group,  String code,  String? name,  String? caption,  DateTime? expires)?  groupInvite,TResult? Function( int seconds)?  disappearingTimer,TResult? Function( String id,  String text,  String? params)?  buttonReply,TResult? Function( String? title,  String? body,  String? footer,  List<Button> buttons)?  interactive,TResult? Function( MessageKey target,  MessageContent content)?  comment,TResult? Function( Product product,  String seller,  String? text,  Media? image)?  product,TResult? Function( String orderId,  String token,  String seller,  String? title,  String? text,  int itemCount,  Money? total)?  order,TResult? Function( bool video,  bool missed,  int seconds)?  callLog,TResult? Function( String kind)?  other,}) {final _that = this;
switch (_that) {
case MessageContent_Text() when text != null:
return text(_that.text,_that.preview);case MessageContent_Image() when image != null:
return image(_that.media,_that.caption);case MessageContent_Video() when video != null:
return video(_that.media,_that.caption,_that.gif,_that.round);case MessageContent_Audio() when audio != null:
return audio(_that.media,_that.voice,_that.waveform);case MessageContent_Document() when document != null:
return document(_that.media,_that.fileName,_that.title,_that.caption,_that.pageCount);case MessageContent_Sticker() when sticker != null:
return sticker(_that.media,_that.animated);case MessageContent_StickerPack() when stickerPack != null:
return stickerPack(_that.media,_that.id,_that.name,_that.publisher);case MessageContent_Location() when location != null:
return location(_that.location);case MessageContent_LiveLocation() when liveLocation != null:
return liveLocation(_that.location,_that.sequence);case MessageContent_Contacts() when contacts != null:
return contacts(_that.contacts);case MessageContent_Poll() when poll != null:
return poll(_that.poll);case MessageContent_PollVote() when pollVote != null:
return pollVote(_that.poll,_that.optionHashes);case MessageContent_Event() when event != null:
return event(_that.event);case MessageContent_EventReply() when eventReply != null:
return eventReply(_that.event,_that.reply,_that.extraGuests);case MessageContent_Reaction() when reaction != null:
return reaction(_that.target,_that.emoji);case MessageContent_Edit() when edit != null:
return edit(_that.target,_that.content);case MessageContent_Deleted() when deleted != null:
return deleted(_that.target);case MessageContent_Pinned() when pinned != null:
return pinned(_that.target,_that.pinned);case MessageContent_Kept() when kept != null:
return kept(_that.target,_that.kept);case MessageContent_Album() when album != null:
return album(_that.images,_that.videos);case MessageContent_AlbumItem() when albumItem != null:
return albumItem(_that.album,_that.content);case MessageContent_GroupInvite() when groupInvite != null:
return groupInvite(_that.group,_that.code,_that.name,_that.caption,_that.expires);case MessageContent_DisappearingTimer() when disappearingTimer != null:
return disappearingTimer(_that.seconds);case MessageContent_ButtonReply() when buttonReply != null:
return buttonReply(_that.id,_that.text,_that.params);case MessageContent_Interactive() when interactive != null:
return interactive(_that.title,_that.body,_that.footer,_that.buttons);case MessageContent_Comment() when comment != null:
return comment(_that.target,_that.content);case MessageContent_Product() when product != null:
return product(_that.product,_that.seller,_that.text,_that.image);case MessageContent_Order() when order != null:
return order(_that.orderId,_that.token,_that.seller,_that.title,_that.text,_that.itemCount,_that.total);case MessageContent_CallLog() when callLog != null:
return callLog(_that.video,_that.missed,_that.seconds);case MessageContent_Other() when other != null:
return other(_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class MessageContent_Text extends MessageContent {
  const MessageContent_Text({required this.text, this.preview}): super._();
  

 final  String text;
 final  LinkPreview? preview;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_TextCopyWith<MessageContent_Text> get copyWith => _$MessageContent_TextCopyWithImpl<MessageContent_Text>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Text&&(identical(other.text, text) || other.text == text)&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode => Object.hash(runtimeType,text,preview);

@override
String toString() {
  return 'MessageContent.text(text: $text, preview: $preview)';
}


}

/// @nodoc
abstract mixin class $MessageContent_TextCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_TextCopyWith(MessageContent_Text value, $Res Function(MessageContent_Text) _then) = _$MessageContent_TextCopyWithImpl;
@useResult
$Res call({
 String text, LinkPreview? preview
});




}
/// @nodoc
class _$MessageContent_TextCopyWithImpl<$Res>
    implements $MessageContent_TextCopyWith<$Res> {
  _$MessageContent_TextCopyWithImpl(this._self, this._then);

  final MessageContent_Text _self;
  final $Res Function(MessageContent_Text) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,Object? preview = freezed,}) {
  return _then(MessageContent_Text(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as LinkPreview?,
  ));
}


}

/// @nodoc


class MessageContent_Image extends MessageContent {
  const MessageContent_Image({required this.media, this.caption}): super._();
  

 final  Media media;
 final  String? caption;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_ImageCopyWith<MessageContent_Image> get copyWith => _$MessageContent_ImageCopyWithImpl<MessageContent_Image>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Image&&(identical(other.media, media) || other.media == media)&&(identical(other.caption, caption) || other.caption == caption));
}


@override
int get hashCode => Object.hash(runtimeType,media,caption);

@override
String toString() {
  return 'MessageContent.image(media: $media, caption: $caption)';
}


}

/// @nodoc
abstract mixin class $MessageContent_ImageCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_ImageCopyWith(MessageContent_Image value, $Res Function(MessageContent_Image) _then) = _$MessageContent_ImageCopyWithImpl;
@useResult
$Res call({
 Media media, String? caption
});




}
/// @nodoc
class _$MessageContent_ImageCopyWithImpl<$Res>
    implements $MessageContent_ImageCopyWith<$Res> {
  _$MessageContent_ImageCopyWithImpl(this._self, this._then);

  final MessageContent_Image _self;
  final $Res Function(MessageContent_Image) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? media = null,Object? caption = freezed,}) {
  return _then(MessageContent_Image(
media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as Media,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class MessageContent_Video extends MessageContent {
  const MessageContent_Video({required this.media, this.caption, required this.gif, required this.round}): super._();
  

 final  Media media;
 final  String? caption;
 final  bool gif;
 final  bool round;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_VideoCopyWith<MessageContent_Video> get copyWith => _$MessageContent_VideoCopyWithImpl<MessageContent_Video>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Video&&(identical(other.media, media) || other.media == media)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.gif, gif) || other.gif == gif)&&(identical(other.round, round) || other.round == round));
}


@override
int get hashCode => Object.hash(runtimeType,media,caption,gif,round);

@override
String toString() {
  return 'MessageContent.video(media: $media, caption: $caption, gif: $gif, round: $round)';
}


}

/// @nodoc
abstract mixin class $MessageContent_VideoCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_VideoCopyWith(MessageContent_Video value, $Res Function(MessageContent_Video) _then) = _$MessageContent_VideoCopyWithImpl;
@useResult
$Res call({
 Media media, String? caption, bool gif, bool round
});




}
/// @nodoc
class _$MessageContent_VideoCopyWithImpl<$Res>
    implements $MessageContent_VideoCopyWith<$Res> {
  _$MessageContent_VideoCopyWithImpl(this._self, this._then);

  final MessageContent_Video _self;
  final $Res Function(MessageContent_Video) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? media = null,Object? caption = freezed,Object? gif = null,Object? round = null,}) {
  return _then(MessageContent_Video(
media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as Media,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,gif: null == gif ? _self.gif : gif // ignore: cast_nullable_to_non_nullable
as bool,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class MessageContent_Audio extends MessageContent {
  const MessageContent_Audio({required this.media, required this.voice, this.waveform}): super._();
  

 final  Media media;
 final  bool voice;
 final  Uint8List? waveform;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_AudioCopyWith<MessageContent_Audio> get copyWith => _$MessageContent_AudioCopyWithImpl<MessageContent_Audio>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Audio&&(identical(other.media, media) || other.media == media)&&(identical(other.voice, voice) || other.voice == voice)&&const DeepCollectionEquality().equals(other.waveform, waveform));
}


@override
int get hashCode => Object.hash(runtimeType,media,voice,const DeepCollectionEquality().hash(waveform));

@override
String toString() {
  return 'MessageContent.audio(media: $media, voice: $voice, waveform: $waveform)';
}


}

/// @nodoc
abstract mixin class $MessageContent_AudioCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_AudioCopyWith(MessageContent_Audio value, $Res Function(MessageContent_Audio) _then) = _$MessageContent_AudioCopyWithImpl;
@useResult
$Res call({
 Media media, bool voice, Uint8List? waveform
});




}
/// @nodoc
class _$MessageContent_AudioCopyWithImpl<$Res>
    implements $MessageContent_AudioCopyWith<$Res> {
  _$MessageContent_AudioCopyWithImpl(this._self, this._then);

  final MessageContent_Audio _self;
  final $Res Function(MessageContent_Audio) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? media = null,Object? voice = null,Object? waveform = freezed,}) {
  return _then(MessageContent_Audio(
media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as Media,voice: null == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as bool,waveform: freezed == waveform ? _self.waveform : waveform // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}


}

/// @nodoc


class MessageContent_Document extends MessageContent {
  const MessageContent_Document({required this.media, this.fileName, this.title, this.caption, this.pageCount}): super._();
  

 final  Media media;
 final  String? fileName;
 final  String? title;
 final  String? caption;
 final  int? pageCount;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_DocumentCopyWith<MessageContent_Document> get copyWith => _$MessageContent_DocumentCopyWithImpl<MessageContent_Document>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Document&&(identical(other.media, media) || other.media == media)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.title, title) || other.title == title)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.pageCount, pageCount) || other.pageCount == pageCount));
}


@override
int get hashCode => Object.hash(runtimeType,media,fileName,title,caption,pageCount);

@override
String toString() {
  return 'MessageContent.document(media: $media, fileName: $fileName, title: $title, caption: $caption, pageCount: $pageCount)';
}


}

/// @nodoc
abstract mixin class $MessageContent_DocumentCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_DocumentCopyWith(MessageContent_Document value, $Res Function(MessageContent_Document) _then) = _$MessageContent_DocumentCopyWithImpl;
@useResult
$Res call({
 Media media, String? fileName, String? title, String? caption, int? pageCount
});




}
/// @nodoc
class _$MessageContent_DocumentCopyWithImpl<$Res>
    implements $MessageContent_DocumentCopyWith<$Res> {
  _$MessageContent_DocumentCopyWithImpl(this._self, this._then);

  final MessageContent_Document _self;
  final $Res Function(MessageContent_Document) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? media = null,Object? fileName = freezed,Object? title = freezed,Object? caption = freezed,Object? pageCount = freezed,}) {
  return _then(MessageContent_Document(
media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as Media,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,pageCount: freezed == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class MessageContent_Sticker extends MessageContent {
  const MessageContent_Sticker({required this.media, required this.animated}): super._();
  

 final  Media media;
 final  bool animated;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_StickerCopyWith<MessageContent_Sticker> get copyWith => _$MessageContent_StickerCopyWithImpl<MessageContent_Sticker>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Sticker&&(identical(other.media, media) || other.media == media)&&(identical(other.animated, animated) || other.animated == animated));
}


@override
int get hashCode => Object.hash(runtimeType,media,animated);

@override
String toString() {
  return 'MessageContent.sticker(media: $media, animated: $animated)';
}


}

/// @nodoc
abstract mixin class $MessageContent_StickerCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_StickerCopyWith(MessageContent_Sticker value, $Res Function(MessageContent_Sticker) _then) = _$MessageContent_StickerCopyWithImpl;
@useResult
$Res call({
 Media media, bool animated
});




}
/// @nodoc
class _$MessageContent_StickerCopyWithImpl<$Res>
    implements $MessageContent_StickerCopyWith<$Res> {
  _$MessageContent_StickerCopyWithImpl(this._self, this._then);

  final MessageContent_Sticker _self;
  final $Res Function(MessageContent_Sticker) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? media = null,Object? animated = null,}) {
  return _then(MessageContent_Sticker(
media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as Media,animated: null == animated ? _self.animated : animated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class MessageContent_StickerPack extends MessageContent {
  const MessageContent_StickerPack({required this.media, required this.id, required this.name, required this.publisher}): super._();
  

 final  Media media;
 final  String id;
 final  String name;
 final  String publisher;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_StickerPackCopyWith<MessageContent_StickerPack> get copyWith => _$MessageContent_StickerPackCopyWithImpl<MessageContent_StickerPack>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_StickerPack&&(identical(other.media, media) || other.media == media)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.publisher, publisher) || other.publisher == publisher));
}


@override
int get hashCode => Object.hash(runtimeType,media,id,name,publisher);

@override
String toString() {
  return 'MessageContent.stickerPack(media: $media, id: $id, name: $name, publisher: $publisher)';
}


}

/// @nodoc
abstract mixin class $MessageContent_StickerPackCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_StickerPackCopyWith(MessageContent_StickerPack value, $Res Function(MessageContent_StickerPack) _then) = _$MessageContent_StickerPackCopyWithImpl;
@useResult
$Res call({
 Media media, String id, String name, String publisher
});




}
/// @nodoc
class _$MessageContent_StickerPackCopyWithImpl<$Res>
    implements $MessageContent_StickerPackCopyWith<$Res> {
  _$MessageContent_StickerPackCopyWithImpl(this._self, this._then);

  final MessageContent_StickerPack _self;
  final $Res Function(MessageContent_StickerPack) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? media = null,Object? id = null,Object? name = null,Object? publisher = null,}) {
  return _then(MessageContent_StickerPack(
media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as Media,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,publisher: null == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MessageContent_Location extends MessageContent {
  const MessageContent_Location({required this.location}): super._();
  

 final  Location location;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_LocationCopyWith<MessageContent_Location> get copyWith => _$MessageContent_LocationCopyWithImpl<MessageContent_Location>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Location&&(identical(other.location, location) || other.location == location));
}


@override
int get hashCode => Object.hash(runtimeType,location);

@override
String toString() {
  return 'MessageContent.location(location: $location)';
}


}

/// @nodoc
abstract mixin class $MessageContent_LocationCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_LocationCopyWith(MessageContent_Location value, $Res Function(MessageContent_Location) _then) = _$MessageContent_LocationCopyWithImpl;
@useResult
$Res call({
 Location location
});




}
/// @nodoc
class _$MessageContent_LocationCopyWithImpl<$Res>
    implements $MessageContent_LocationCopyWith<$Res> {
  _$MessageContent_LocationCopyWithImpl(this._self, this._then);

  final MessageContent_Location _self;
  final $Res Function(MessageContent_Location) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? location = null,}) {
  return _then(MessageContent_Location(
location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as Location,
  ));
}


}

/// @nodoc


class MessageContent_LiveLocation extends MessageContent {
  const MessageContent_LiveLocation({required this.location, required this.sequence}): super._();
  

 final  Location location;
 final  int sequence;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_LiveLocationCopyWith<MessageContent_LiveLocation> get copyWith => _$MessageContent_LiveLocationCopyWithImpl<MessageContent_LiveLocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_LiveLocation&&(identical(other.location, location) || other.location == location)&&(identical(other.sequence, sequence) || other.sequence == sequence));
}


@override
int get hashCode => Object.hash(runtimeType,location,sequence);

@override
String toString() {
  return 'MessageContent.liveLocation(location: $location, sequence: $sequence)';
}


}

/// @nodoc
abstract mixin class $MessageContent_LiveLocationCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_LiveLocationCopyWith(MessageContent_LiveLocation value, $Res Function(MessageContent_LiveLocation) _then) = _$MessageContent_LiveLocationCopyWithImpl;
@useResult
$Res call({
 Location location, int sequence
});




}
/// @nodoc
class _$MessageContent_LiveLocationCopyWithImpl<$Res>
    implements $MessageContent_LiveLocationCopyWith<$Res> {
  _$MessageContent_LiveLocationCopyWithImpl(this._self, this._then);

  final MessageContent_LiveLocation _self;
  final $Res Function(MessageContent_LiveLocation) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? location = null,Object? sequence = null,}) {
  return _then(MessageContent_LiveLocation(
location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as Location,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MessageContent_Contacts extends MessageContent {
  const MessageContent_Contacts({required final  List<ContactCard> contacts}): _contacts = contacts,super._();
  

 final  List<ContactCard> _contacts;
 List<ContactCard> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}


/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_ContactsCopyWith<MessageContent_Contacts> get copyWith => _$MessageContent_ContactsCopyWithImpl<MessageContent_Contacts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Contacts&&const DeepCollectionEquality().equals(other._contacts, _contacts));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_contacts));

@override
String toString() {
  return 'MessageContent.contacts(contacts: $contacts)';
}


}

/// @nodoc
abstract mixin class $MessageContent_ContactsCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_ContactsCopyWith(MessageContent_Contacts value, $Res Function(MessageContent_Contacts) _then) = _$MessageContent_ContactsCopyWithImpl;
@useResult
$Res call({
 List<ContactCard> contacts
});




}
/// @nodoc
class _$MessageContent_ContactsCopyWithImpl<$Res>
    implements $MessageContent_ContactsCopyWith<$Res> {
  _$MessageContent_ContactsCopyWithImpl(this._self, this._then);

  final MessageContent_Contacts _self;
  final $Res Function(MessageContent_Contacts) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? contacts = null,}) {
  return _then(MessageContent_Contacts(
contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<ContactCard>,
  ));
}


}

/// @nodoc


class MessageContent_Poll extends MessageContent {
  const MessageContent_Poll({required this.poll}): super._();
  

 final  Poll poll;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_PollCopyWith<MessageContent_Poll> get copyWith => _$MessageContent_PollCopyWithImpl<MessageContent_Poll>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Poll&&(identical(other.poll, poll) || other.poll == poll));
}


@override
int get hashCode => Object.hash(runtimeType,poll);

@override
String toString() {
  return 'MessageContent.poll(poll: $poll)';
}


}

/// @nodoc
abstract mixin class $MessageContent_PollCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_PollCopyWith(MessageContent_Poll value, $Res Function(MessageContent_Poll) _then) = _$MessageContent_PollCopyWithImpl;
@useResult
$Res call({
 Poll poll
});


$PollCopyWith<$Res> get poll;

}
/// @nodoc
class _$MessageContent_PollCopyWithImpl<$Res>
    implements $MessageContent_PollCopyWith<$Res> {
  _$MessageContent_PollCopyWithImpl(this._self, this._then);

  final MessageContent_Poll _self;
  final $Res Function(MessageContent_Poll) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? poll = null,}) {
  return _then(MessageContent_Poll(
poll: null == poll ? _self.poll : poll // ignore: cast_nullable_to_non_nullable
as Poll,
  ));
}

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PollCopyWith<$Res> get poll {
  
  return $PollCopyWith<$Res>(_self.poll, (value) {
    return _then(_self.copyWith(poll: value));
  });
}
}

/// @nodoc


class MessageContent_PollVote extends MessageContent {
  const MessageContent_PollVote({required this.poll, final  List<String>? optionHashes}): _optionHashes = optionHashes,super._();
  

 final  MessageKey poll;
 final  List<String>? _optionHashes;
 List<String>? get optionHashes {
  final value = _optionHashes;
  if (value == null) return null;
  if (_optionHashes is EqualUnmodifiableListView) return _optionHashes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_PollVoteCopyWith<MessageContent_PollVote> get copyWith => _$MessageContent_PollVoteCopyWithImpl<MessageContent_PollVote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_PollVote&&(identical(other.poll, poll) || other.poll == poll)&&const DeepCollectionEquality().equals(other._optionHashes, _optionHashes));
}


@override
int get hashCode => Object.hash(runtimeType,poll,const DeepCollectionEquality().hash(_optionHashes));

@override
String toString() {
  return 'MessageContent.pollVote(poll: $poll, optionHashes: $optionHashes)';
}


}

/// @nodoc
abstract mixin class $MessageContent_PollVoteCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_PollVoteCopyWith(MessageContent_PollVote value, $Res Function(MessageContent_PollVote) _then) = _$MessageContent_PollVoteCopyWithImpl;
@useResult
$Res call({
 MessageKey poll, List<String>? optionHashes
});




}
/// @nodoc
class _$MessageContent_PollVoteCopyWithImpl<$Res>
    implements $MessageContent_PollVoteCopyWith<$Res> {
  _$MessageContent_PollVoteCopyWithImpl(this._self, this._then);

  final MessageContent_PollVote _self;
  final $Res Function(MessageContent_PollVote) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? poll = null,Object? optionHashes = freezed,}) {
  return _then(MessageContent_PollVote(
poll: null == poll ? _self.poll : poll // ignore: cast_nullable_to_non_nullable
as MessageKey,optionHashes: freezed == optionHashes ? _self._optionHashes : optionHashes // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

/// @nodoc


class MessageContent_Event extends MessageContent {
  const MessageContent_Event({required this.event}): super._();
  

 final  CalendarEvent event;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_EventCopyWith<MessageContent_Event> get copyWith => _$MessageContent_EventCopyWithImpl<MessageContent_Event>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Event&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode => Object.hash(runtimeType,event);

@override
String toString() {
  return 'MessageContent.event(event: $event)';
}


}

/// @nodoc
abstract mixin class $MessageContent_EventCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_EventCopyWith(MessageContent_Event value, $Res Function(MessageContent_Event) _then) = _$MessageContent_EventCopyWithImpl;
@useResult
$Res call({
 CalendarEvent event
});


$CalendarEventCopyWith<$Res> get event;

}
/// @nodoc
class _$MessageContent_EventCopyWithImpl<$Res>
    implements $MessageContent_EventCopyWith<$Res> {
  _$MessageContent_EventCopyWithImpl(this._self, this._then);

  final MessageContent_Event _self;
  final $Res Function(MessageContent_Event) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? event = null,}) {
  return _then(MessageContent_Event(
event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as CalendarEvent,
  ));
}

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CalendarEventCopyWith<$Res> get event {
  
  return $CalendarEventCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}

/// @nodoc


class MessageContent_EventReply extends MessageContent {
  const MessageContent_EventReply({required this.event, this.reply, required this.extraGuests}): super._();
  

 final  MessageKey event;
 final  EventReply? reply;
 final  int extraGuests;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_EventReplyCopyWith<MessageContent_EventReply> get copyWith => _$MessageContent_EventReplyCopyWithImpl<MessageContent_EventReply>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_EventReply&&(identical(other.event, event) || other.event == event)&&(identical(other.reply, reply) || other.reply == reply)&&(identical(other.extraGuests, extraGuests) || other.extraGuests == extraGuests));
}


@override
int get hashCode => Object.hash(runtimeType,event,reply,extraGuests);

@override
String toString() {
  return 'MessageContent.eventReply(event: $event, reply: $reply, extraGuests: $extraGuests)';
}


}

/// @nodoc
abstract mixin class $MessageContent_EventReplyCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_EventReplyCopyWith(MessageContent_EventReply value, $Res Function(MessageContent_EventReply) _then) = _$MessageContent_EventReplyCopyWithImpl;
@useResult
$Res call({
 MessageKey event, EventReply? reply, int extraGuests
});




}
/// @nodoc
class _$MessageContent_EventReplyCopyWithImpl<$Res>
    implements $MessageContent_EventReplyCopyWith<$Res> {
  _$MessageContent_EventReplyCopyWithImpl(this._self, this._then);

  final MessageContent_EventReply _self;
  final $Res Function(MessageContent_EventReply) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? event = null,Object? reply = freezed,Object? extraGuests = null,}) {
  return _then(MessageContent_EventReply(
event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as MessageKey,reply: freezed == reply ? _self.reply : reply // ignore: cast_nullable_to_non_nullable
as EventReply?,extraGuests: null == extraGuests ? _self.extraGuests : extraGuests // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MessageContent_Reaction extends MessageContent {
  const MessageContent_Reaction({required this.target, required this.emoji}): super._();
  

 final  MessageKey target;
 final  String emoji;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_ReactionCopyWith<MessageContent_Reaction> get copyWith => _$MessageContent_ReactionCopyWithImpl<MessageContent_Reaction>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Reaction&&(identical(other.target, target) || other.target == target)&&(identical(other.emoji, emoji) || other.emoji == emoji));
}


@override
int get hashCode => Object.hash(runtimeType,target,emoji);

@override
String toString() {
  return 'MessageContent.reaction(target: $target, emoji: $emoji)';
}


}

/// @nodoc
abstract mixin class $MessageContent_ReactionCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_ReactionCopyWith(MessageContent_Reaction value, $Res Function(MessageContent_Reaction) _then) = _$MessageContent_ReactionCopyWithImpl;
@useResult
$Res call({
 MessageKey target, String emoji
});




}
/// @nodoc
class _$MessageContent_ReactionCopyWithImpl<$Res>
    implements $MessageContent_ReactionCopyWith<$Res> {
  _$MessageContent_ReactionCopyWithImpl(this._self, this._then);

  final MessageContent_Reaction _self;
  final $Res Function(MessageContent_Reaction) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? target = null,Object? emoji = null,}) {
  return _then(MessageContent_Reaction(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as MessageKey,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MessageContent_Edit extends MessageContent {
  const MessageContent_Edit({required this.target, required this.content}): super._();
  

 final  MessageKey target;
 final  MessageContent content;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_EditCopyWith<MessageContent_Edit> get copyWith => _$MessageContent_EditCopyWithImpl<MessageContent_Edit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Edit&&(identical(other.target, target) || other.target == target)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,target,content);

@override
String toString() {
  return 'MessageContent.edit(target: $target, content: $content)';
}


}

/// @nodoc
abstract mixin class $MessageContent_EditCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_EditCopyWith(MessageContent_Edit value, $Res Function(MessageContent_Edit) _then) = _$MessageContent_EditCopyWithImpl;
@useResult
$Res call({
 MessageKey target, MessageContent content
});


$MessageContentCopyWith<$Res> get content;

}
/// @nodoc
class _$MessageContent_EditCopyWithImpl<$Res>
    implements $MessageContent_EditCopyWith<$Res> {
  _$MessageContent_EditCopyWithImpl(this._self, this._then);

  final MessageContent_Edit _self;
  final $Res Function(MessageContent_Edit) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? target = null,Object? content = null,}) {
  return _then(MessageContent_Edit(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as MessageKey,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as MessageContent,
  ));
}

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageContentCopyWith<$Res> get content {
  
  return $MessageContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}

/// @nodoc


class MessageContent_Deleted extends MessageContent {
  const MessageContent_Deleted({required this.target}): super._();
  

 final  MessageKey target;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_DeletedCopyWith<MessageContent_Deleted> get copyWith => _$MessageContent_DeletedCopyWithImpl<MessageContent_Deleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Deleted&&(identical(other.target, target) || other.target == target));
}


@override
int get hashCode => Object.hash(runtimeType,target);

@override
String toString() {
  return 'MessageContent.deleted(target: $target)';
}


}

/// @nodoc
abstract mixin class $MessageContent_DeletedCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_DeletedCopyWith(MessageContent_Deleted value, $Res Function(MessageContent_Deleted) _then) = _$MessageContent_DeletedCopyWithImpl;
@useResult
$Res call({
 MessageKey target
});




}
/// @nodoc
class _$MessageContent_DeletedCopyWithImpl<$Res>
    implements $MessageContent_DeletedCopyWith<$Res> {
  _$MessageContent_DeletedCopyWithImpl(this._self, this._then);

  final MessageContent_Deleted _self;
  final $Res Function(MessageContent_Deleted) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? target = null,}) {
  return _then(MessageContent_Deleted(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as MessageKey,
  ));
}


}

/// @nodoc


class MessageContent_Pinned extends MessageContent {
  const MessageContent_Pinned({required this.target, required this.pinned}): super._();
  

 final  MessageKey target;
 final  bool pinned;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_PinnedCopyWith<MessageContent_Pinned> get copyWith => _$MessageContent_PinnedCopyWithImpl<MessageContent_Pinned>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Pinned&&(identical(other.target, target) || other.target == target)&&(identical(other.pinned, pinned) || other.pinned == pinned));
}


@override
int get hashCode => Object.hash(runtimeType,target,pinned);

@override
String toString() {
  return 'MessageContent.pinned(target: $target, pinned: $pinned)';
}


}

/// @nodoc
abstract mixin class $MessageContent_PinnedCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_PinnedCopyWith(MessageContent_Pinned value, $Res Function(MessageContent_Pinned) _then) = _$MessageContent_PinnedCopyWithImpl;
@useResult
$Res call({
 MessageKey target, bool pinned
});




}
/// @nodoc
class _$MessageContent_PinnedCopyWithImpl<$Res>
    implements $MessageContent_PinnedCopyWith<$Res> {
  _$MessageContent_PinnedCopyWithImpl(this._self, this._then);

  final MessageContent_Pinned _self;
  final $Res Function(MessageContent_Pinned) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? target = null,Object? pinned = null,}) {
  return _then(MessageContent_Pinned(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as MessageKey,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class MessageContent_Kept extends MessageContent {
  const MessageContent_Kept({required this.target, required this.kept}): super._();
  

 final  MessageKey target;
 final  bool kept;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_KeptCopyWith<MessageContent_Kept> get copyWith => _$MessageContent_KeptCopyWithImpl<MessageContent_Kept>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Kept&&(identical(other.target, target) || other.target == target)&&(identical(other.kept, kept) || other.kept == kept));
}


@override
int get hashCode => Object.hash(runtimeType,target,kept);

@override
String toString() {
  return 'MessageContent.kept(target: $target, kept: $kept)';
}


}

/// @nodoc
abstract mixin class $MessageContent_KeptCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_KeptCopyWith(MessageContent_Kept value, $Res Function(MessageContent_Kept) _then) = _$MessageContent_KeptCopyWithImpl;
@useResult
$Res call({
 MessageKey target, bool kept
});




}
/// @nodoc
class _$MessageContent_KeptCopyWithImpl<$Res>
    implements $MessageContent_KeptCopyWith<$Res> {
  _$MessageContent_KeptCopyWithImpl(this._self, this._then);

  final MessageContent_Kept _self;
  final $Res Function(MessageContent_Kept) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? target = null,Object? kept = null,}) {
  return _then(MessageContent_Kept(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as MessageKey,kept: null == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class MessageContent_Album extends MessageContent {
  const MessageContent_Album({required this.images, required this.videos}): super._();
  

 final  int images;
 final  int videos;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_AlbumCopyWith<MessageContent_Album> get copyWith => _$MessageContent_AlbumCopyWithImpl<MessageContent_Album>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Album&&(identical(other.images, images) || other.images == images)&&(identical(other.videos, videos) || other.videos == videos));
}


@override
int get hashCode => Object.hash(runtimeType,images,videos);

@override
String toString() {
  return 'MessageContent.album(images: $images, videos: $videos)';
}


}

/// @nodoc
abstract mixin class $MessageContent_AlbumCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_AlbumCopyWith(MessageContent_Album value, $Res Function(MessageContent_Album) _then) = _$MessageContent_AlbumCopyWithImpl;
@useResult
$Res call({
 int images, int videos
});




}
/// @nodoc
class _$MessageContent_AlbumCopyWithImpl<$Res>
    implements $MessageContent_AlbumCopyWith<$Res> {
  _$MessageContent_AlbumCopyWithImpl(this._self, this._then);

  final MessageContent_Album _self;
  final $Res Function(MessageContent_Album) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? images = null,Object? videos = null,}) {
  return _then(MessageContent_Album(
images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as int,videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MessageContent_AlbumItem extends MessageContent {
  const MessageContent_AlbumItem({required this.album, required this.content}): super._();
  

 final  MessageKey album;
 final  MessageContent content;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_AlbumItemCopyWith<MessageContent_AlbumItem> get copyWith => _$MessageContent_AlbumItemCopyWithImpl<MessageContent_AlbumItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_AlbumItem&&(identical(other.album, album) || other.album == album)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,album,content);

@override
String toString() {
  return 'MessageContent.albumItem(album: $album, content: $content)';
}


}

/// @nodoc
abstract mixin class $MessageContent_AlbumItemCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_AlbumItemCopyWith(MessageContent_AlbumItem value, $Res Function(MessageContent_AlbumItem) _then) = _$MessageContent_AlbumItemCopyWithImpl;
@useResult
$Res call({
 MessageKey album, MessageContent content
});


$MessageContentCopyWith<$Res> get content;

}
/// @nodoc
class _$MessageContent_AlbumItemCopyWithImpl<$Res>
    implements $MessageContent_AlbumItemCopyWith<$Res> {
  _$MessageContent_AlbumItemCopyWithImpl(this._self, this._then);

  final MessageContent_AlbumItem _self;
  final $Res Function(MessageContent_AlbumItem) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? album = null,Object? content = null,}) {
  return _then(MessageContent_AlbumItem(
album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as MessageKey,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as MessageContent,
  ));
}

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageContentCopyWith<$Res> get content {
  
  return $MessageContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}

/// @nodoc


class MessageContent_GroupInvite extends MessageContent {
  const MessageContent_GroupInvite({required this.group, required this.code, this.name, this.caption, this.expires}): super._();
  

 final  String group;
 final  String code;
 final  String? name;
 final  String? caption;
 final  DateTime? expires;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_GroupInviteCopyWith<MessageContent_GroupInvite> get copyWith => _$MessageContent_GroupInviteCopyWithImpl<MessageContent_GroupInvite>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_GroupInvite&&(identical(other.group, group) || other.group == group)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.expires, expires) || other.expires == expires));
}


@override
int get hashCode => Object.hash(runtimeType,group,code,name,caption,expires);

@override
String toString() {
  return 'MessageContent.groupInvite(group: $group, code: $code, name: $name, caption: $caption, expires: $expires)';
}


}

/// @nodoc
abstract mixin class $MessageContent_GroupInviteCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_GroupInviteCopyWith(MessageContent_GroupInvite value, $Res Function(MessageContent_GroupInvite) _then) = _$MessageContent_GroupInviteCopyWithImpl;
@useResult
$Res call({
 String group, String code, String? name, String? caption, DateTime? expires
});




}
/// @nodoc
class _$MessageContent_GroupInviteCopyWithImpl<$Res>
    implements $MessageContent_GroupInviteCopyWith<$Res> {
  _$MessageContent_GroupInviteCopyWithImpl(this._self, this._then);

  final MessageContent_GroupInvite _self;
  final $Res Function(MessageContent_GroupInvite) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,Object? code = null,Object? name = freezed,Object? caption = freezed,Object? expires = freezed,}) {
  return _then(MessageContent_GroupInvite(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,expires: freezed == expires ? _self.expires : expires // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class MessageContent_DisappearingTimer extends MessageContent {
  const MessageContent_DisappearingTimer({required this.seconds}): super._();
  

 final  int seconds;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_DisappearingTimerCopyWith<MessageContent_DisappearingTimer> get copyWith => _$MessageContent_DisappearingTimerCopyWithImpl<MessageContent_DisappearingTimer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_DisappearingTimer&&(identical(other.seconds, seconds) || other.seconds == seconds));
}


@override
int get hashCode => Object.hash(runtimeType,seconds);

@override
String toString() {
  return 'MessageContent.disappearingTimer(seconds: $seconds)';
}


}

/// @nodoc
abstract mixin class $MessageContent_DisappearingTimerCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_DisappearingTimerCopyWith(MessageContent_DisappearingTimer value, $Res Function(MessageContent_DisappearingTimer) _then) = _$MessageContent_DisappearingTimerCopyWithImpl;
@useResult
$Res call({
 int seconds
});




}
/// @nodoc
class _$MessageContent_DisappearingTimerCopyWithImpl<$Res>
    implements $MessageContent_DisappearingTimerCopyWith<$Res> {
  _$MessageContent_DisappearingTimerCopyWithImpl(this._self, this._then);

  final MessageContent_DisappearingTimer _self;
  final $Res Function(MessageContent_DisappearingTimer) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? seconds = null,}) {
  return _then(MessageContent_DisappearingTimer(
seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MessageContent_ButtonReply extends MessageContent {
  const MessageContent_ButtonReply({required this.id, required this.text, this.params}): super._();
  

 final  String id;
 final  String text;
 final  String? params;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_ButtonReplyCopyWith<MessageContent_ButtonReply> get copyWith => _$MessageContent_ButtonReplyCopyWithImpl<MessageContent_ButtonReply>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_ButtonReply&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.params, params) || other.params == params));
}


@override
int get hashCode => Object.hash(runtimeType,id,text,params);

@override
String toString() {
  return 'MessageContent.buttonReply(id: $id, text: $text, params: $params)';
}


}

/// @nodoc
abstract mixin class $MessageContent_ButtonReplyCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_ButtonReplyCopyWith(MessageContent_ButtonReply value, $Res Function(MessageContent_ButtonReply) _then) = _$MessageContent_ButtonReplyCopyWithImpl;
@useResult
$Res call({
 String id, String text, String? params
});




}
/// @nodoc
class _$MessageContent_ButtonReplyCopyWithImpl<$Res>
    implements $MessageContent_ButtonReplyCopyWith<$Res> {
  _$MessageContent_ButtonReplyCopyWithImpl(this._self, this._then);

  final MessageContent_ButtonReply _self;
  final $Res Function(MessageContent_ButtonReply) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? params = freezed,}) {
  return _then(MessageContent_ButtonReply(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,params: freezed == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class MessageContent_Interactive extends MessageContent {
  const MessageContent_Interactive({this.title, this.body, this.footer, required final  List<Button> buttons}): _buttons = buttons,super._();
  

 final  String? title;
 final  String? body;
 final  String? footer;
 final  List<Button> _buttons;
 List<Button> get buttons {
  if (_buttons is EqualUnmodifiableListView) return _buttons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_buttons);
}


/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_InteractiveCopyWith<MessageContent_Interactive> get copyWith => _$MessageContent_InteractiveCopyWithImpl<MessageContent_Interactive>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Interactive&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.footer, footer) || other.footer == footer)&&const DeepCollectionEquality().equals(other._buttons, _buttons));
}


@override
int get hashCode => Object.hash(runtimeType,title,body,footer,const DeepCollectionEquality().hash(_buttons));

@override
String toString() {
  return 'MessageContent.interactive(title: $title, body: $body, footer: $footer, buttons: $buttons)';
}


}

/// @nodoc
abstract mixin class $MessageContent_InteractiveCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_InteractiveCopyWith(MessageContent_Interactive value, $Res Function(MessageContent_Interactive) _then) = _$MessageContent_InteractiveCopyWithImpl;
@useResult
$Res call({
 String? title, String? body, String? footer, List<Button> buttons
});




}
/// @nodoc
class _$MessageContent_InteractiveCopyWithImpl<$Res>
    implements $MessageContent_InteractiveCopyWith<$Res> {
  _$MessageContent_InteractiveCopyWithImpl(this._self, this._then);

  final MessageContent_Interactive _self;
  final $Res Function(MessageContent_Interactive) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? body = freezed,Object? footer = freezed,Object? buttons = null,}) {
  return _then(MessageContent_Interactive(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,body: freezed == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String?,footer: freezed == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String?,buttons: null == buttons ? _self._buttons : buttons // ignore: cast_nullable_to_non_nullable
as List<Button>,
  ));
}


}

/// @nodoc


class MessageContent_Comment extends MessageContent {
  const MessageContent_Comment({required this.target, required this.content}): super._();
  

 final  MessageKey target;
 final  MessageContent content;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_CommentCopyWith<MessageContent_Comment> get copyWith => _$MessageContent_CommentCopyWithImpl<MessageContent_Comment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Comment&&(identical(other.target, target) || other.target == target)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,target,content);

@override
String toString() {
  return 'MessageContent.comment(target: $target, content: $content)';
}


}

/// @nodoc
abstract mixin class $MessageContent_CommentCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_CommentCopyWith(MessageContent_Comment value, $Res Function(MessageContent_Comment) _then) = _$MessageContent_CommentCopyWithImpl;
@useResult
$Res call({
 MessageKey target, MessageContent content
});


$MessageContentCopyWith<$Res> get content;

}
/// @nodoc
class _$MessageContent_CommentCopyWithImpl<$Res>
    implements $MessageContent_CommentCopyWith<$Res> {
  _$MessageContent_CommentCopyWithImpl(this._self, this._then);

  final MessageContent_Comment _self;
  final $Res Function(MessageContent_Comment) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? target = null,Object? content = null,}) {
  return _then(MessageContent_Comment(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as MessageKey,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as MessageContent,
  ));
}

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageContentCopyWith<$Res> get content {
  
  return $MessageContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}

/// @nodoc


class MessageContent_Product extends MessageContent {
  const MessageContent_Product({required this.product, required this.seller, this.text, this.image}): super._();
  

 final  Product product;
 final  String seller;
 final  String? text;
 final  Media? image;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_ProductCopyWith<MessageContent_Product> get copyWith => _$MessageContent_ProductCopyWithImpl<MessageContent_Product>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Product&&(identical(other.product, product) || other.product == product)&&(identical(other.seller, seller) || other.seller == seller)&&(identical(other.text, text) || other.text == text)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode => Object.hash(runtimeType,product,seller,text,image);

@override
String toString() {
  return 'MessageContent.product(product: $product, seller: $seller, text: $text, image: $image)';
}


}

/// @nodoc
abstract mixin class $MessageContent_ProductCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_ProductCopyWith(MessageContent_Product value, $Res Function(MessageContent_Product) _then) = _$MessageContent_ProductCopyWithImpl;
@useResult
$Res call({
 Product product, String seller, String? text, Media? image
});


$ProductCopyWith<$Res> get product;

}
/// @nodoc
class _$MessageContent_ProductCopyWithImpl<$Res>
    implements $MessageContent_ProductCopyWith<$Res> {
  _$MessageContent_ProductCopyWithImpl(this._self, this._then);

  final MessageContent_Product _self;
  final $Res Function(MessageContent_Product) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,Object? seller = null,Object? text = freezed,Object? image = freezed,}) {
  return _then(MessageContent_Product(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,seller: null == seller ? _self.seller : seller // ignore: cast_nullable_to_non_nullable
as String,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as Media?,
  ));
}

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

/// @nodoc


class MessageContent_Order extends MessageContent {
  const MessageContent_Order({required this.orderId, required this.token, required this.seller, this.title, this.text, required this.itemCount, this.total}): super._();
  

 final  String orderId;
 final  String token;
 final  String seller;
 final  String? title;
 final  String? text;
 final  int itemCount;
 final  Money? total;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_OrderCopyWith<MessageContent_Order> get copyWith => _$MessageContent_OrderCopyWithImpl<MessageContent_Order>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Order&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.token, token) || other.token == token)&&(identical(other.seller, seller) || other.seller == seller)&&(identical(other.title, title) || other.title == title)&&(identical(other.text, text) || other.text == text)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,orderId,token,seller,title,text,itemCount,total);

@override
String toString() {
  return 'MessageContent.order(orderId: $orderId, token: $token, seller: $seller, title: $title, text: $text, itemCount: $itemCount, total: $total)';
}


}

/// @nodoc
abstract mixin class $MessageContent_OrderCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_OrderCopyWith(MessageContent_Order value, $Res Function(MessageContent_Order) _then) = _$MessageContent_OrderCopyWithImpl;
@useResult
$Res call({
 String orderId, String token, String seller, String? title, String? text, int itemCount, Money? total
});


$MoneyCopyWith<$Res>? get total;

}
/// @nodoc
class _$MessageContent_OrderCopyWithImpl<$Res>
    implements $MessageContent_OrderCopyWith<$Res> {
  _$MessageContent_OrderCopyWithImpl(this._self, this._then);

  final MessageContent_Order _self;
  final $Res Function(MessageContent_Order) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? token = null,Object? seller = null,Object? title = freezed,Object? text = freezed,Object? itemCount = null,Object? total = freezed,}) {
  return _then(MessageContent_Order(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,seller: null == seller ? _self.seller : seller // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money?,
  ));
}

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get total {
    if (_self.total == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.total!, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}

/// @nodoc


class MessageContent_CallLog extends MessageContent {
  const MessageContent_CallLog({required this.video, required this.missed, required this.seconds}): super._();
  

 final  bool video;
 final  bool missed;
 final  int seconds;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_CallLogCopyWith<MessageContent_CallLog> get copyWith => _$MessageContent_CallLogCopyWithImpl<MessageContent_CallLog>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_CallLog&&(identical(other.video, video) || other.video == video)&&(identical(other.missed, missed) || other.missed == missed)&&(identical(other.seconds, seconds) || other.seconds == seconds));
}


@override
int get hashCode => Object.hash(runtimeType,video,missed,seconds);

@override
String toString() {
  return 'MessageContent.callLog(video: $video, missed: $missed, seconds: $seconds)';
}


}

/// @nodoc
abstract mixin class $MessageContent_CallLogCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_CallLogCopyWith(MessageContent_CallLog value, $Res Function(MessageContent_CallLog) _then) = _$MessageContent_CallLogCopyWithImpl;
@useResult
$Res call({
 bool video, bool missed, int seconds
});




}
/// @nodoc
class _$MessageContent_CallLogCopyWithImpl<$Res>
    implements $MessageContent_CallLogCopyWith<$Res> {
  _$MessageContent_CallLogCopyWithImpl(this._self, this._then);

  final MessageContent_CallLog _self;
  final $Res Function(MessageContent_CallLog) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? video = null,Object? missed = null,Object? seconds = null,}) {
  return _then(MessageContent_CallLog(
video: null == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as bool,missed: null == missed ? _self.missed : missed // ignore: cast_nullable_to_non_nullable
as bool,seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MessageContent_Other extends MessageContent {
  const MessageContent_Other({required this.kind}): super._();
  

 final  String kind;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageContent_OtherCopyWith<MessageContent_Other> get copyWith => _$MessageContent_OtherCopyWithImpl<MessageContent_Other>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageContent_Other&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode => Object.hash(runtimeType,kind);

@override
String toString() {
  return 'MessageContent.other(kind: $kind)';
}


}

/// @nodoc
abstract mixin class $MessageContent_OtherCopyWith<$Res> implements $MessageContentCopyWith<$Res> {
  factory $MessageContent_OtherCopyWith(MessageContent_Other value, $Res Function(MessageContent_Other) _then) = _$MessageContent_OtherCopyWithImpl;
@useResult
$Res call({
 String kind
});




}
/// @nodoc
class _$MessageContent_OtherCopyWithImpl<$Res>
    implements $MessageContent_OtherCopyWith<$Res> {
  _$MessageContent_OtherCopyWithImpl(this._self, this._then);

  final MessageContent_Other _self;
  final $Res Function(MessageContent_Other) _then;

/// Create a copy of MessageContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,}) {
  return _then(MessageContent_Other(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Poll {

 String get question; List<PollOption> get options;/// How many options one person may choose; 0 means any number.
 int get selectable;/// The right answer of a quiz.
 String? get correctOption;
/// Create a copy of Poll
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PollCopyWith<Poll> get copyWith => _$PollCopyWithImpl<Poll>(this as Poll, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Poll&&(identical(other.question, question) || other.question == question)&&const DeepCollectionEquality().equals(other.options, options)&&(identical(other.selectable, selectable) || other.selectable == selectable)&&(identical(other.correctOption, correctOption) || other.correctOption == correctOption));
}


@override
int get hashCode => Object.hash(runtimeType,question,const DeepCollectionEquality().hash(options),selectable,correctOption);

@override
String toString() {
  return 'Poll(question: $question, options: $options, selectable: $selectable, correctOption: $correctOption)';
}


}

/// @nodoc
abstract mixin class $PollCopyWith<$Res>  {
  factory $PollCopyWith(Poll value, $Res Function(Poll) _then) = _$PollCopyWithImpl;
@useResult
$Res call({
 String question, List<PollOption> options, int selectable, String? correctOption
});




}
/// @nodoc
class _$PollCopyWithImpl<$Res>
    implements $PollCopyWith<$Res> {
  _$PollCopyWithImpl(this._self, this._then);

  final Poll _self;
  final $Res Function(Poll) _then;

/// Create a copy of Poll
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? question = null,Object? options = null,Object? selectable = null,Object? correctOption = freezed,}) {
  return _then(_self.copyWith(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<PollOption>,selectable: null == selectable ? _self.selectable : selectable // ignore: cast_nullable_to_non_nullable
as int,correctOption: freezed == correctOption ? _self.correctOption : correctOption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Poll].
extension PollPatterns on Poll {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Poll value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Poll() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Poll value)  $default,){
final _that = this;
switch (_that) {
case _Poll():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Poll value)?  $default,){
final _that = this;
switch (_that) {
case _Poll() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String question,  List<PollOption> options,  int selectable,  String? correctOption)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Poll() when $default != null:
return $default(_that.question,_that.options,_that.selectable,_that.correctOption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String question,  List<PollOption> options,  int selectable,  String? correctOption)  $default,) {final _that = this;
switch (_that) {
case _Poll():
return $default(_that.question,_that.options,_that.selectable,_that.correctOption);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String question,  List<PollOption> options,  int selectable,  String? correctOption)?  $default,) {final _that = this;
switch (_that) {
case _Poll() when $default != null:
return $default(_that.question,_that.options,_that.selectable,_that.correctOption);case _:
  return null;

}
}

}

/// @nodoc


class _Poll implements Poll {
  const _Poll({required this.question, required final  List<PollOption> options, required this.selectable, this.correctOption}): _options = options;
  

@override final  String question;
 final  List<PollOption> _options;
@override List<PollOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

/// How many options one person may choose; 0 means any number.
@override final  int selectable;
/// The right answer of a quiz.
@override final  String? correctOption;

/// Create a copy of Poll
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PollCopyWith<_Poll> get copyWith => __$PollCopyWithImpl<_Poll>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Poll&&(identical(other.question, question) || other.question == question)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.selectable, selectable) || other.selectable == selectable)&&(identical(other.correctOption, correctOption) || other.correctOption == correctOption));
}


@override
int get hashCode => Object.hash(runtimeType,question,const DeepCollectionEquality().hash(_options),selectable,correctOption);

@override
String toString() {
  return 'Poll(question: $question, options: $options, selectable: $selectable, correctOption: $correctOption)';
}


}

/// @nodoc
abstract mixin class _$PollCopyWith<$Res> implements $PollCopyWith<$Res> {
  factory _$PollCopyWith(_Poll value, $Res Function(_Poll) _then) = __$PollCopyWithImpl;
@override @useResult
$Res call({
 String question, List<PollOption> options, int selectable, String? correctOption
});




}
/// @nodoc
class __$PollCopyWithImpl<$Res>
    implements _$PollCopyWith<$Res> {
  __$PollCopyWithImpl(this._self, this._then);

  final _Poll _self;
  final $Res Function(_Poll) _then;

/// Create a copy of Poll
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? question = null,Object? options = null,Object? selectable = null,Object? correctOption = freezed,}) {
  return _then(_Poll(
question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<PollOption>,selectable: null == selectable ? _self.selectable : selectable // ignore: cast_nullable_to_non_nullable
as int,correctOption: freezed == correctOption ? _self.correctOption : correctOption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$PollOption {

 String get name;/// How votes name this option.
 String get hash;
/// Create a copy of PollOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PollOptionCopyWith<PollOption> get copyWith => _$PollOptionCopyWithImpl<PollOption>(this as PollOption, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PollOption&&(identical(other.name, name) || other.name == name)&&(identical(other.hash, hash) || other.hash == hash));
}


@override
int get hashCode => Object.hash(runtimeType,name,hash);

@override
String toString() {
  return 'PollOption(name: $name, hash: $hash)';
}


}

/// @nodoc
abstract mixin class $PollOptionCopyWith<$Res>  {
  factory $PollOptionCopyWith(PollOption value, $Res Function(PollOption) _then) = _$PollOptionCopyWithImpl;
@useResult
$Res call({
 String name, String hash
});




}
/// @nodoc
class _$PollOptionCopyWithImpl<$Res>
    implements $PollOptionCopyWith<$Res> {
  _$PollOptionCopyWithImpl(this._self, this._then);

  final PollOption _self;
  final $Res Function(PollOption) _then;

/// Create a copy of PollOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? hash = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PollOption].
extension PollOptionPatterns on PollOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PollOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PollOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PollOption value)  $default,){
final _that = this;
switch (_that) {
case _PollOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PollOption value)?  $default,){
final _that = this;
switch (_that) {
case _PollOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String hash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PollOption() when $default != null:
return $default(_that.name,_that.hash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String hash)  $default,) {final _that = this;
switch (_that) {
case _PollOption():
return $default(_that.name,_that.hash);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String hash)?  $default,) {final _that = this;
switch (_that) {
case _PollOption() when $default != null:
return $default(_that.name,_that.hash);case _:
  return null;

}
}

}

/// @nodoc


class _PollOption implements PollOption {
  const _PollOption({required this.name, required this.hash});
  

@override final  String name;
/// How votes name this option.
@override final  String hash;

/// Create a copy of PollOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PollOptionCopyWith<_PollOption> get copyWith => __$PollOptionCopyWithImpl<_PollOption>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PollOption&&(identical(other.name, name) || other.name == name)&&(identical(other.hash, hash) || other.hash == hash));
}


@override
int get hashCode => Object.hash(runtimeType,name,hash);

@override
String toString() {
  return 'PollOption(name: $name, hash: $hash)';
}


}

/// @nodoc
abstract mixin class _$PollOptionCopyWith<$Res> implements $PollOptionCopyWith<$Res> {
  factory _$PollOptionCopyWith(_PollOption value, $Res Function(_PollOption) _then) = __$PollOptionCopyWithImpl;
@override @useResult
$Res call({
 String name, String hash
});




}
/// @nodoc
class __$PollOptionCopyWithImpl<$Res>
    implements _$PollOptionCopyWith<$Res> {
  __$PollOptionCopyWithImpl(this._self, this._then);

  final _PollOption _self;
  final $Res Function(_PollOption) _then;

/// Create a copy of PollOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? hash = null,}) {
  return _then(_PollOption(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,hash: null == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$QuotedMessage {

 MessageKey get key; MessageContent get content;
/// Create a copy of QuotedMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuotedMessageCopyWith<QuotedMessage> get copyWith => _$QuotedMessageCopyWithImpl<QuotedMessage>(this as QuotedMessage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuotedMessage&&(identical(other.key, key) || other.key == key)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,key,content);

@override
String toString() {
  return 'QuotedMessage(key: $key, content: $content)';
}


}

/// @nodoc
abstract mixin class $QuotedMessageCopyWith<$Res>  {
  factory $QuotedMessageCopyWith(QuotedMessage value, $Res Function(QuotedMessage) _then) = _$QuotedMessageCopyWithImpl;
@useResult
$Res call({
 MessageKey key, MessageContent content
});


$MessageContentCopyWith<$Res> get content;

}
/// @nodoc
class _$QuotedMessageCopyWithImpl<$Res>
    implements $QuotedMessageCopyWith<$Res> {
  _$QuotedMessageCopyWithImpl(this._self, this._then);

  final QuotedMessage _self;
  final $Res Function(QuotedMessage) _then;

/// Create a copy of QuotedMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? content = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as MessageKey,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as MessageContent,
  ));
}
/// Create a copy of QuotedMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageContentCopyWith<$Res> get content {
  
  return $MessageContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}


/// Adds pattern-matching-related methods to [QuotedMessage].
extension QuotedMessagePatterns on QuotedMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuotedMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuotedMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuotedMessage value)  $default,){
final _that = this;
switch (_that) {
case _QuotedMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuotedMessage value)?  $default,){
final _that = this;
switch (_that) {
case _QuotedMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MessageKey key,  MessageContent content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuotedMessage() when $default != null:
return $default(_that.key,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MessageKey key,  MessageContent content)  $default,) {final _that = this;
switch (_that) {
case _QuotedMessage():
return $default(_that.key,_that.content);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MessageKey key,  MessageContent content)?  $default,) {final _that = this;
switch (_that) {
case _QuotedMessage() when $default != null:
return $default(_that.key,_that.content);case _:
  return null;

}
}

}

/// @nodoc


class _QuotedMessage implements QuotedMessage {
  const _QuotedMessage({required this.key, required this.content});
  

@override final  MessageKey key;
@override final  MessageContent content;

/// Create a copy of QuotedMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuotedMessageCopyWith<_QuotedMessage> get copyWith => __$QuotedMessageCopyWithImpl<_QuotedMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuotedMessage&&(identical(other.key, key) || other.key == key)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode => Object.hash(runtimeType,key,content);

@override
String toString() {
  return 'QuotedMessage(key: $key, content: $content)';
}


}

/// @nodoc
abstract mixin class _$QuotedMessageCopyWith<$Res> implements $QuotedMessageCopyWith<$Res> {
  factory _$QuotedMessageCopyWith(_QuotedMessage value, $Res Function(_QuotedMessage) _then) = __$QuotedMessageCopyWithImpl;
@override @useResult
$Res call({
 MessageKey key, MessageContent content
});


@override $MessageContentCopyWith<$Res> get content;

}
/// @nodoc
class __$QuotedMessageCopyWithImpl<$Res>
    implements _$QuotedMessageCopyWith<$Res> {
  __$QuotedMessageCopyWithImpl(this._self, this._then);

  final _QuotedMessage _self;
  final $Res Function(_QuotedMessage) _then;

/// Create a copy of QuotedMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? content = null,}) {
  return _then(_QuotedMessage(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as MessageKey,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as MessageContent,
  ));
}

/// Create a copy of QuotedMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageContentCopyWith<$Res> get content {
  
  return $MessageContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}

// dart format on
