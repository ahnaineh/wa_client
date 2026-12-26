// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calls.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CallEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallEvent()';
}


}

/// @nodoc
class $CallEventCopyWith<$Res>  {
$CallEventCopyWith(CallEvent _, $Res Function(CallEvent) __);
}


/// Adds pattern-matching-related methods to [CallEvent].
extension CallEventPatterns on CallEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CallEvent_Connected value)?  connected,TResult Function( CallEvent_MuteChanged value)?  muteChanged,TResult Function( CallEvent_VideoRequested value)?  videoRequested,TResult Function( CallEvent_VideoChanged value)?  videoChanged,TResult Function( CallEvent_KeyframeNeeded value)?  keyframeNeeded,TResult Function( CallEvent_ParticipantsChanged value)?  participantsChanged,TResult Function( CallEvent_WaitingRoomChanged value)?  waitingRoomChanged,TResult Function( CallEvent_HandRaised value)?  handRaised,TResult Function( CallEvent_ScreenShared value)?  screenShared,TResult Function( CallEvent_Reacted value)?  reacted,TResult Function( CallEvent_Trouble value)?  trouble,TResult Function( CallEvent_Ended value)?  ended,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CallEvent_Connected() when connected != null:
return connected(_that);case CallEvent_MuteChanged() when muteChanged != null:
return muteChanged(_that);case CallEvent_VideoRequested() when videoRequested != null:
return videoRequested(_that);case CallEvent_VideoChanged() when videoChanged != null:
return videoChanged(_that);case CallEvent_KeyframeNeeded() when keyframeNeeded != null:
return keyframeNeeded(_that);case CallEvent_ParticipantsChanged() when participantsChanged != null:
return participantsChanged(_that);case CallEvent_WaitingRoomChanged() when waitingRoomChanged != null:
return waitingRoomChanged(_that);case CallEvent_HandRaised() when handRaised != null:
return handRaised(_that);case CallEvent_ScreenShared() when screenShared != null:
return screenShared(_that);case CallEvent_Reacted() when reacted != null:
return reacted(_that);case CallEvent_Trouble() when trouble != null:
return trouble(_that);case CallEvent_Ended() when ended != null:
return ended(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CallEvent_Connected value)  connected,required TResult Function( CallEvent_MuteChanged value)  muteChanged,required TResult Function( CallEvent_VideoRequested value)  videoRequested,required TResult Function( CallEvent_VideoChanged value)  videoChanged,required TResult Function( CallEvent_KeyframeNeeded value)  keyframeNeeded,required TResult Function( CallEvent_ParticipantsChanged value)  participantsChanged,required TResult Function( CallEvent_WaitingRoomChanged value)  waitingRoomChanged,required TResult Function( CallEvent_HandRaised value)  handRaised,required TResult Function( CallEvent_ScreenShared value)  screenShared,required TResult Function( CallEvent_Reacted value)  reacted,required TResult Function( CallEvent_Trouble value)  trouble,required TResult Function( CallEvent_Ended value)  ended,}){
final _that = this;
switch (_that) {
case CallEvent_Connected():
return connected(_that);case CallEvent_MuteChanged():
return muteChanged(_that);case CallEvent_VideoRequested():
return videoRequested(_that);case CallEvent_VideoChanged():
return videoChanged(_that);case CallEvent_KeyframeNeeded():
return keyframeNeeded(_that);case CallEvent_ParticipantsChanged():
return participantsChanged(_that);case CallEvent_WaitingRoomChanged():
return waitingRoomChanged(_that);case CallEvent_HandRaised():
return handRaised(_that);case CallEvent_ScreenShared():
return screenShared(_that);case CallEvent_Reacted():
return reacted(_that);case CallEvent_Trouble():
return trouble(_that);case CallEvent_Ended():
return ended(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CallEvent_Connected value)?  connected,TResult? Function( CallEvent_MuteChanged value)?  muteChanged,TResult? Function( CallEvent_VideoRequested value)?  videoRequested,TResult? Function( CallEvent_VideoChanged value)?  videoChanged,TResult? Function( CallEvent_KeyframeNeeded value)?  keyframeNeeded,TResult? Function( CallEvent_ParticipantsChanged value)?  participantsChanged,TResult? Function( CallEvent_WaitingRoomChanged value)?  waitingRoomChanged,TResult? Function( CallEvent_HandRaised value)?  handRaised,TResult? Function( CallEvent_ScreenShared value)?  screenShared,TResult? Function( CallEvent_Reacted value)?  reacted,TResult? Function( CallEvent_Trouble value)?  trouble,TResult? Function( CallEvent_Ended value)?  ended,}){
final _that = this;
switch (_that) {
case CallEvent_Connected() when connected != null:
return connected(_that);case CallEvent_MuteChanged() when muteChanged != null:
return muteChanged(_that);case CallEvent_VideoRequested() when videoRequested != null:
return videoRequested(_that);case CallEvent_VideoChanged() when videoChanged != null:
return videoChanged(_that);case CallEvent_KeyframeNeeded() when keyframeNeeded != null:
return keyframeNeeded(_that);case CallEvent_ParticipantsChanged() when participantsChanged != null:
return participantsChanged(_that);case CallEvent_WaitingRoomChanged() when waitingRoomChanged != null:
return waitingRoomChanged(_that);case CallEvent_HandRaised() when handRaised != null:
return handRaised(_that);case CallEvent_ScreenShared() when screenShared != null:
return screenShared(_that);case CallEvent_Reacted() when reacted != null:
return reacted(_that);case CallEvent_Trouble() when trouble != null:
return trouble(_that);case CallEvent_Ended() when ended != null:
return ended(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  connected,TResult Function( String person,  bool muted)?  muteChanged,TResult Function()?  videoRequested,TResult Function( bool visible,  int? rotation)?  videoChanged,TResult Function()?  keyframeNeeded,TResult Function( List<CallParticipant> participants)?  participantsChanged,TResult Function( List<String> people)?  waitingRoomChanged,TResult Function( String person,  bool raised)?  handRaised,TResult Function( String person,  bool sharing)?  screenShared,TResult Function( String person,  String? emoji)?  reacted,TResult Function( String message)?  trouble,TResult Function( CallEnd reason,  String? message)?  ended,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CallEvent_Connected() when connected != null:
return connected();case CallEvent_MuteChanged() when muteChanged != null:
return muteChanged(_that.person,_that.muted);case CallEvent_VideoRequested() when videoRequested != null:
return videoRequested();case CallEvent_VideoChanged() when videoChanged != null:
return videoChanged(_that.visible,_that.rotation);case CallEvent_KeyframeNeeded() when keyframeNeeded != null:
return keyframeNeeded();case CallEvent_ParticipantsChanged() when participantsChanged != null:
return participantsChanged(_that.participants);case CallEvent_WaitingRoomChanged() when waitingRoomChanged != null:
return waitingRoomChanged(_that.people);case CallEvent_HandRaised() when handRaised != null:
return handRaised(_that.person,_that.raised);case CallEvent_ScreenShared() when screenShared != null:
return screenShared(_that.person,_that.sharing);case CallEvent_Reacted() when reacted != null:
return reacted(_that.person,_that.emoji);case CallEvent_Trouble() when trouble != null:
return trouble(_that.message);case CallEvent_Ended() when ended != null:
return ended(_that.reason,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  connected,required TResult Function( String person,  bool muted)  muteChanged,required TResult Function()  videoRequested,required TResult Function( bool visible,  int? rotation)  videoChanged,required TResult Function()  keyframeNeeded,required TResult Function( List<CallParticipant> participants)  participantsChanged,required TResult Function( List<String> people)  waitingRoomChanged,required TResult Function( String person,  bool raised)  handRaised,required TResult Function( String person,  bool sharing)  screenShared,required TResult Function( String person,  String? emoji)  reacted,required TResult Function( String message)  trouble,required TResult Function( CallEnd reason,  String? message)  ended,}) {final _that = this;
switch (_that) {
case CallEvent_Connected():
return connected();case CallEvent_MuteChanged():
return muteChanged(_that.person,_that.muted);case CallEvent_VideoRequested():
return videoRequested();case CallEvent_VideoChanged():
return videoChanged(_that.visible,_that.rotation);case CallEvent_KeyframeNeeded():
return keyframeNeeded();case CallEvent_ParticipantsChanged():
return participantsChanged(_that.participants);case CallEvent_WaitingRoomChanged():
return waitingRoomChanged(_that.people);case CallEvent_HandRaised():
return handRaised(_that.person,_that.raised);case CallEvent_ScreenShared():
return screenShared(_that.person,_that.sharing);case CallEvent_Reacted():
return reacted(_that.person,_that.emoji);case CallEvent_Trouble():
return trouble(_that.message);case CallEvent_Ended():
return ended(_that.reason,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  connected,TResult? Function( String person,  bool muted)?  muteChanged,TResult? Function()?  videoRequested,TResult? Function( bool visible,  int? rotation)?  videoChanged,TResult? Function()?  keyframeNeeded,TResult? Function( List<CallParticipant> participants)?  participantsChanged,TResult? Function( List<String> people)?  waitingRoomChanged,TResult? Function( String person,  bool raised)?  handRaised,TResult? Function( String person,  bool sharing)?  screenShared,TResult? Function( String person,  String? emoji)?  reacted,TResult? Function( String message)?  trouble,TResult? Function( CallEnd reason,  String? message)?  ended,}) {final _that = this;
switch (_that) {
case CallEvent_Connected() when connected != null:
return connected();case CallEvent_MuteChanged() when muteChanged != null:
return muteChanged(_that.person,_that.muted);case CallEvent_VideoRequested() when videoRequested != null:
return videoRequested();case CallEvent_VideoChanged() when videoChanged != null:
return videoChanged(_that.visible,_that.rotation);case CallEvent_KeyframeNeeded() when keyframeNeeded != null:
return keyframeNeeded();case CallEvent_ParticipantsChanged() when participantsChanged != null:
return participantsChanged(_that.participants);case CallEvent_WaitingRoomChanged() when waitingRoomChanged != null:
return waitingRoomChanged(_that.people);case CallEvent_HandRaised() when handRaised != null:
return handRaised(_that.person,_that.raised);case CallEvent_ScreenShared() when screenShared != null:
return screenShared(_that.person,_that.sharing);case CallEvent_Reacted() when reacted != null:
return reacted(_that.person,_that.emoji);case CallEvent_Trouble() when trouble != null:
return trouble(_that.message);case CallEvent_Ended() when ended != null:
return ended(_that.reason,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class CallEvent_Connected extends CallEvent {
  const CallEvent_Connected(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_Connected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallEvent.connected()';
}


}




/// @nodoc


class CallEvent_MuteChanged extends CallEvent {
  const CallEvent_MuteChanged({required this.person, required this.muted}): super._();
  

 final  String person;
 final  bool muted;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_MuteChangedCopyWith<CallEvent_MuteChanged> get copyWith => _$CallEvent_MuteChangedCopyWithImpl<CallEvent_MuteChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_MuteChanged&&(identical(other.person, person) || other.person == person)&&(identical(other.muted, muted) || other.muted == muted));
}


@override
int get hashCode => Object.hash(runtimeType,person,muted);

@override
String toString() {
  return 'CallEvent.muteChanged(person: $person, muted: $muted)';
}


}

/// @nodoc
abstract mixin class $CallEvent_MuteChangedCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_MuteChangedCopyWith(CallEvent_MuteChanged value, $Res Function(CallEvent_MuteChanged) _then) = _$CallEvent_MuteChangedCopyWithImpl;
@useResult
$Res call({
 String person, bool muted
});




}
/// @nodoc
class _$CallEvent_MuteChangedCopyWithImpl<$Res>
    implements $CallEvent_MuteChangedCopyWith<$Res> {
  _$CallEvent_MuteChangedCopyWithImpl(this._self, this._then);

  final CallEvent_MuteChanged _self;
  final $Res Function(CallEvent_MuteChanged) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? person = null,Object? muted = null,}) {
  return _then(CallEvent_MuteChanged(
person: null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as String,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CallEvent_VideoRequested extends CallEvent {
  const CallEvent_VideoRequested(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_VideoRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallEvent.videoRequested()';
}


}




/// @nodoc


class CallEvent_VideoChanged extends CallEvent {
  const CallEvent_VideoChanged({required this.visible, this.rotation}): super._();
  

 final  bool visible;
 final  int? rotation;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_VideoChangedCopyWith<CallEvent_VideoChanged> get copyWith => _$CallEvent_VideoChangedCopyWithImpl<CallEvent_VideoChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_VideoChanged&&(identical(other.visible, visible) || other.visible == visible)&&(identical(other.rotation, rotation) || other.rotation == rotation));
}


@override
int get hashCode => Object.hash(runtimeType,visible,rotation);

@override
String toString() {
  return 'CallEvent.videoChanged(visible: $visible, rotation: $rotation)';
}


}

/// @nodoc
abstract mixin class $CallEvent_VideoChangedCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_VideoChangedCopyWith(CallEvent_VideoChanged value, $Res Function(CallEvent_VideoChanged) _then) = _$CallEvent_VideoChangedCopyWithImpl;
@useResult
$Res call({
 bool visible, int? rotation
});




}
/// @nodoc
class _$CallEvent_VideoChangedCopyWithImpl<$Res>
    implements $CallEvent_VideoChangedCopyWith<$Res> {
  _$CallEvent_VideoChangedCopyWithImpl(this._self, this._then);

  final CallEvent_VideoChanged _self;
  final $Res Function(CallEvent_VideoChanged) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? visible = null,Object? rotation = freezed,}) {
  return _then(CallEvent_VideoChanged(
visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,rotation: freezed == rotation ? _self.rotation : rotation // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class CallEvent_KeyframeNeeded extends CallEvent {
  const CallEvent_KeyframeNeeded(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_KeyframeNeeded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CallEvent.keyframeNeeded()';
}


}




/// @nodoc


class CallEvent_ParticipantsChanged extends CallEvent {
  const CallEvent_ParticipantsChanged({required final  List<CallParticipant> participants}): _participants = participants,super._();
  

 final  List<CallParticipant> _participants;
 List<CallParticipant> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}


/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_ParticipantsChangedCopyWith<CallEvent_ParticipantsChanged> get copyWith => _$CallEvent_ParticipantsChangedCopyWithImpl<CallEvent_ParticipantsChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_ParticipantsChanged&&const DeepCollectionEquality().equals(other._participants, _participants));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_participants));

@override
String toString() {
  return 'CallEvent.participantsChanged(participants: $participants)';
}


}

/// @nodoc
abstract mixin class $CallEvent_ParticipantsChangedCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_ParticipantsChangedCopyWith(CallEvent_ParticipantsChanged value, $Res Function(CallEvent_ParticipantsChanged) _then) = _$CallEvent_ParticipantsChangedCopyWithImpl;
@useResult
$Res call({
 List<CallParticipant> participants
});




}
/// @nodoc
class _$CallEvent_ParticipantsChangedCopyWithImpl<$Res>
    implements $CallEvent_ParticipantsChangedCopyWith<$Res> {
  _$CallEvent_ParticipantsChangedCopyWithImpl(this._self, this._then);

  final CallEvent_ParticipantsChanged _self;
  final $Res Function(CallEvent_ParticipantsChanged) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? participants = null,}) {
  return _then(CallEvent_ParticipantsChanged(
participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<CallParticipant>,
  ));
}


}

/// @nodoc


class CallEvent_WaitingRoomChanged extends CallEvent {
  const CallEvent_WaitingRoomChanged({required final  List<String> people}): _people = people,super._();
  

 final  List<String> _people;
 List<String> get people {
  if (_people is EqualUnmodifiableListView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_people);
}


/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_WaitingRoomChangedCopyWith<CallEvent_WaitingRoomChanged> get copyWith => _$CallEvent_WaitingRoomChangedCopyWithImpl<CallEvent_WaitingRoomChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_WaitingRoomChanged&&const DeepCollectionEquality().equals(other._people, _people));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_people));

@override
String toString() {
  return 'CallEvent.waitingRoomChanged(people: $people)';
}


}

/// @nodoc
abstract mixin class $CallEvent_WaitingRoomChangedCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_WaitingRoomChangedCopyWith(CallEvent_WaitingRoomChanged value, $Res Function(CallEvent_WaitingRoomChanged) _then) = _$CallEvent_WaitingRoomChangedCopyWithImpl;
@useResult
$Res call({
 List<String> people
});




}
/// @nodoc
class _$CallEvent_WaitingRoomChangedCopyWithImpl<$Res>
    implements $CallEvent_WaitingRoomChangedCopyWith<$Res> {
  _$CallEvent_WaitingRoomChangedCopyWithImpl(this._self, this._then);

  final CallEvent_WaitingRoomChanged _self;
  final $Res Function(CallEvent_WaitingRoomChanged) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? people = null,}) {
  return _then(CallEvent_WaitingRoomChanged(
people: null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class CallEvent_HandRaised extends CallEvent {
  const CallEvent_HandRaised({required this.person, required this.raised}): super._();
  

 final  String person;
 final  bool raised;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_HandRaisedCopyWith<CallEvent_HandRaised> get copyWith => _$CallEvent_HandRaisedCopyWithImpl<CallEvent_HandRaised>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_HandRaised&&(identical(other.person, person) || other.person == person)&&(identical(other.raised, raised) || other.raised == raised));
}


@override
int get hashCode => Object.hash(runtimeType,person,raised);

@override
String toString() {
  return 'CallEvent.handRaised(person: $person, raised: $raised)';
}


}

/// @nodoc
abstract mixin class $CallEvent_HandRaisedCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_HandRaisedCopyWith(CallEvent_HandRaised value, $Res Function(CallEvent_HandRaised) _then) = _$CallEvent_HandRaisedCopyWithImpl;
@useResult
$Res call({
 String person, bool raised
});




}
/// @nodoc
class _$CallEvent_HandRaisedCopyWithImpl<$Res>
    implements $CallEvent_HandRaisedCopyWith<$Res> {
  _$CallEvent_HandRaisedCopyWithImpl(this._self, this._then);

  final CallEvent_HandRaised _self;
  final $Res Function(CallEvent_HandRaised) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? person = null,Object? raised = null,}) {
  return _then(CallEvent_HandRaised(
person: null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as String,raised: null == raised ? _self.raised : raised // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CallEvent_ScreenShared extends CallEvent {
  const CallEvent_ScreenShared({required this.person, required this.sharing}): super._();
  

 final  String person;
 final  bool sharing;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_ScreenSharedCopyWith<CallEvent_ScreenShared> get copyWith => _$CallEvent_ScreenSharedCopyWithImpl<CallEvent_ScreenShared>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_ScreenShared&&(identical(other.person, person) || other.person == person)&&(identical(other.sharing, sharing) || other.sharing == sharing));
}


@override
int get hashCode => Object.hash(runtimeType,person,sharing);

@override
String toString() {
  return 'CallEvent.screenShared(person: $person, sharing: $sharing)';
}


}

/// @nodoc
abstract mixin class $CallEvent_ScreenSharedCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_ScreenSharedCopyWith(CallEvent_ScreenShared value, $Res Function(CallEvent_ScreenShared) _then) = _$CallEvent_ScreenSharedCopyWithImpl;
@useResult
$Res call({
 String person, bool sharing
});




}
/// @nodoc
class _$CallEvent_ScreenSharedCopyWithImpl<$Res>
    implements $CallEvent_ScreenSharedCopyWith<$Res> {
  _$CallEvent_ScreenSharedCopyWithImpl(this._self, this._then);

  final CallEvent_ScreenShared _self;
  final $Res Function(CallEvent_ScreenShared) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? person = null,Object? sharing = null,}) {
  return _then(CallEvent_ScreenShared(
person: null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as String,sharing: null == sharing ? _self.sharing : sharing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CallEvent_Reacted extends CallEvent {
  const CallEvent_Reacted({required this.person, this.emoji}): super._();
  

 final  String person;
 final  String? emoji;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_ReactedCopyWith<CallEvent_Reacted> get copyWith => _$CallEvent_ReactedCopyWithImpl<CallEvent_Reacted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_Reacted&&(identical(other.person, person) || other.person == person)&&(identical(other.emoji, emoji) || other.emoji == emoji));
}


@override
int get hashCode => Object.hash(runtimeType,person,emoji);

@override
String toString() {
  return 'CallEvent.reacted(person: $person, emoji: $emoji)';
}


}

/// @nodoc
abstract mixin class $CallEvent_ReactedCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_ReactedCopyWith(CallEvent_Reacted value, $Res Function(CallEvent_Reacted) _then) = _$CallEvent_ReactedCopyWithImpl;
@useResult
$Res call({
 String person, String? emoji
});




}
/// @nodoc
class _$CallEvent_ReactedCopyWithImpl<$Res>
    implements $CallEvent_ReactedCopyWith<$Res> {
  _$CallEvent_ReactedCopyWithImpl(this._self, this._then);

  final CallEvent_Reacted _self;
  final $Res Function(CallEvent_Reacted) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? person = null,Object? emoji = freezed,}) {
  return _then(CallEvent_Reacted(
person: null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class CallEvent_Trouble extends CallEvent {
  const CallEvent_Trouble({required this.message}): super._();
  

 final  String message;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_TroubleCopyWith<CallEvent_Trouble> get copyWith => _$CallEvent_TroubleCopyWithImpl<CallEvent_Trouble>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_Trouble&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CallEvent.trouble(message: $message)';
}


}

/// @nodoc
abstract mixin class $CallEvent_TroubleCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_TroubleCopyWith(CallEvent_Trouble value, $Res Function(CallEvent_Trouble) _then) = _$CallEvent_TroubleCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$CallEvent_TroubleCopyWithImpl<$Res>
    implements $CallEvent_TroubleCopyWith<$Res> {
  _$CallEvent_TroubleCopyWithImpl(this._self, this._then);

  final CallEvent_Trouble _self;
  final $Res Function(CallEvent_Trouble) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(CallEvent_Trouble(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CallEvent_Ended extends CallEvent {
  const CallEvent_Ended({required this.reason, this.message}): super._();
  

 final  CallEnd reason;
 final  String? message;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallEvent_EndedCopyWith<CallEvent_Ended> get copyWith => _$CallEvent_EndedCopyWithImpl<CallEvent_Ended>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallEvent_Ended&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,reason,message);

@override
String toString() {
  return 'CallEvent.ended(reason: $reason, message: $message)';
}


}

/// @nodoc
abstract mixin class $CallEvent_EndedCopyWith<$Res> implements $CallEventCopyWith<$Res> {
  factory $CallEvent_EndedCopyWith(CallEvent_Ended value, $Res Function(CallEvent_Ended) _then) = _$CallEvent_EndedCopyWithImpl;
@useResult
$Res call({
 CallEnd reason, String? message
});




}
/// @nodoc
class _$CallEvent_EndedCopyWithImpl<$Res>
    implements $CallEvent_EndedCopyWith<$Res> {
  _$CallEvent_EndedCopyWithImpl(this._self, this._then);

  final CallEvent_Ended _self;
  final $Res Function(CallEvent_Ended) _then;

/// Create a copy of CallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? message = freezed,}) {
  return _then(CallEvent_Ended(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as CallEnd,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CallLinkInfo {

 String get creator; String? get creatorPhone; bool get video;/// Whether an admin must let people in.
 bool get needsApproval;/// Whether you are such an admin.
 bool get isAdmin;
/// Create a copy of CallLinkInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallLinkInfoCopyWith<CallLinkInfo> get copyWith => _$CallLinkInfoCopyWithImpl<CallLinkInfo>(this as CallLinkInfo, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallLinkInfo&&(identical(other.creator, creator) || other.creator == creator)&&(identical(other.creatorPhone, creatorPhone) || other.creatorPhone == creatorPhone)&&(identical(other.video, video) || other.video == video)&&(identical(other.needsApproval, needsApproval) || other.needsApproval == needsApproval)&&(identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin));
}


@override
int get hashCode => Object.hash(runtimeType,creator,creatorPhone,video,needsApproval,isAdmin);

@override
String toString() {
  return 'CallLinkInfo(creator: $creator, creatorPhone: $creatorPhone, video: $video, needsApproval: $needsApproval, isAdmin: $isAdmin)';
}


}

/// @nodoc
abstract mixin class $CallLinkInfoCopyWith<$Res>  {
  factory $CallLinkInfoCopyWith(CallLinkInfo value, $Res Function(CallLinkInfo) _then) = _$CallLinkInfoCopyWithImpl;
@useResult
$Res call({
 String creator, String? creatorPhone, bool video, bool needsApproval, bool isAdmin
});




}
/// @nodoc
class _$CallLinkInfoCopyWithImpl<$Res>
    implements $CallLinkInfoCopyWith<$Res> {
  _$CallLinkInfoCopyWithImpl(this._self, this._then);

  final CallLinkInfo _self;
  final $Res Function(CallLinkInfo) _then;

/// Create a copy of CallLinkInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? creator = null,Object? creatorPhone = freezed,Object? video = null,Object? needsApproval = null,Object? isAdmin = null,}) {
  return _then(_self.copyWith(
creator: null == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as String,creatorPhone: freezed == creatorPhone ? _self.creatorPhone : creatorPhone // ignore: cast_nullable_to_non_nullable
as String?,video: null == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as bool,needsApproval: null == needsApproval ? _self.needsApproval : needsApproval // ignore: cast_nullable_to_non_nullable
as bool,isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CallLinkInfo].
extension CallLinkInfoPatterns on CallLinkInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallLinkInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallLinkInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallLinkInfo value)  $default,){
final _that = this;
switch (_that) {
case _CallLinkInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallLinkInfo value)?  $default,){
final _that = this;
switch (_that) {
case _CallLinkInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String creator,  String? creatorPhone,  bool video,  bool needsApproval,  bool isAdmin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallLinkInfo() when $default != null:
return $default(_that.creator,_that.creatorPhone,_that.video,_that.needsApproval,_that.isAdmin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String creator,  String? creatorPhone,  bool video,  bool needsApproval,  bool isAdmin)  $default,) {final _that = this;
switch (_that) {
case _CallLinkInfo():
return $default(_that.creator,_that.creatorPhone,_that.video,_that.needsApproval,_that.isAdmin);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String creator,  String? creatorPhone,  bool video,  bool needsApproval,  bool isAdmin)?  $default,) {final _that = this;
switch (_that) {
case _CallLinkInfo() when $default != null:
return $default(_that.creator,_that.creatorPhone,_that.video,_that.needsApproval,_that.isAdmin);case _:
  return null;

}
}

}

/// @nodoc


class _CallLinkInfo implements CallLinkInfo {
  const _CallLinkInfo({required this.creator, this.creatorPhone, required this.video, required this.needsApproval, required this.isAdmin});
  

@override final  String creator;
@override final  String? creatorPhone;
@override final  bool video;
/// Whether an admin must let people in.
@override final  bool needsApproval;
/// Whether you are such an admin.
@override final  bool isAdmin;

/// Create a copy of CallLinkInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallLinkInfoCopyWith<_CallLinkInfo> get copyWith => __$CallLinkInfoCopyWithImpl<_CallLinkInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallLinkInfo&&(identical(other.creator, creator) || other.creator == creator)&&(identical(other.creatorPhone, creatorPhone) || other.creatorPhone == creatorPhone)&&(identical(other.video, video) || other.video == video)&&(identical(other.needsApproval, needsApproval) || other.needsApproval == needsApproval)&&(identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin));
}


@override
int get hashCode => Object.hash(runtimeType,creator,creatorPhone,video,needsApproval,isAdmin);

@override
String toString() {
  return 'CallLinkInfo(creator: $creator, creatorPhone: $creatorPhone, video: $video, needsApproval: $needsApproval, isAdmin: $isAdmin)';
}


}

/// @nodoc
abstract mixin class _$CallLinkInfoCopyWith<$Res> implements $CallLinkInfoCopyWith<$Res> {
  factory _$CallLinkInfoCopyWith(_CallLinkInfo value, $Res Function(_CallLinkInfo) _then) = __$CallLinkInfoCopyWithImpl;
@override @useResult
$Res call({
 String creator, String? creatorPhone, bool video, bool needsApproval, bool isAdmin
});




}
/// @nodoc
class __$CallLinkInfoCopyWithImpl<$Res>
    implements _$CallLinkInfoCopyWith<$Res> {
  __$CallLinkInfoCopyWithImpl(this._self, this._then);

  final _CallLinkInfo _self;
  final $Res Function(_CallLinkInfo) _then;

/// Create a copy of CallLinkInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? creator = null,Object? creatorPhone = freezed,Object? video = null,Object? needsApproval = null,Object? isAdmin = null,}) {
  return _then(_CallLinkInfo(
creator: null == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as String,creatorPhone: freezed == creatorPhone ? _self.creatorPhone : creatorPhone // ignore: cast_nullable_to_non_nullable
as String?,video: null == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as bool,needsApproval: null == needsApproval ? _self.needsApproval : needsApproval // ignore: cast_nullable_to_non_nullable
as bool,isAdmin: null == isAdmin ? _self.isAdmin : isAdmin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CallParticipant {

 String get id; String? get phone;/// Whether they are in the call now.
 bool get connected;
/// Create a copy of CallParticipant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallParticipantCopyWith<CallParticipant> get copyWith => _$CallParticipantCopyWithImpl<CallParticipant>(this as CallParticipant, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallParticipant&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.connected, connected) || other.connected == connected));
}


@override
int get hashCode => Object.hash(runtimeType,id,phone,connected);

@override
String toString() {
  return 'CallParticipant(id: $id, phone: $phone, connected: $connected)';
}


}

/// @nodoc
abstract mixin class $CallParticipantCopyWith<$Res>  {
  factory $CallParticipantCopyWith(CallParticipant value, $Res Function(CallParticipant) _then) = _$CallParticipantCopyWithImpl;
@useResult
$Res call({
 String id, String? phone, bool connected
});




}
/// @nodoc
class _$CallParticipantCopyWithImpl<$Res>
    implements $CallParticipantCopyWith<$Res> {
  _$CallParticipantCopyWithImpl(this._self, this._then);

  final CallParticipant _self;
  final $Res Function(CallParticipant) _then;

/// Create a copy of CallParticipant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? phone = freezed,Object? connected = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CallParticipant].
extension CallParticipantPatterns on CallParticipant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CallParticipant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallParticipant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CallParticipant value)  $default,){
final _that = this;
switch (_that) {
case _CallParticipant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CallParticipant value)?  $default,){
final _that = this;
switch (_that) {
case _CallParticipant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? phone,  bool connected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallParticipant() when $default != null:
return $default(_that.id,_that.phone,_that.connected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? phone,  bool connected)  $default,) {final _that = this;
switch (_that) {
case _CallParticipant():
return $default(_that.id,_that.phone,_that.connected);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? phone,  bool connected)?  $default,) {final _that = this;
switch (_that) {
case _CallParticipant() when $default != null:
return $default(_that.id,_that.phone,_that.connected);case _:
  return null;

}
}

}

/// @nodoc


class _CallParticipant implements CallParticipant {
  const _CallParticipant({required this.id, this.phone, required this.connected});
  

@override final  String id;
@override final  String? phone;
/// Whether they are in the call now.
@override final  bool connected;

/// Create a copy of CallParticipant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallParticipantCopyWith<_CallParticipant> get copyWith => __$CallParticipantCopyWithImpl<_CallParticipant>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallParticipant&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.connected, connected) || other.connected == connected));
}


@override
int get hashCode => Object.hash(runtimeType,id,phone,connected);

@override
String toString() {
  return 'CallParticipant(id: $id, phone: $phone, connected: $connected)';
}


}

/// @nodoc
abstract mixin class _$CallParticipantCopyWith<$Res> implements $CallParticipantCopyWith<$Res> {
  factory _$CallParticipantCopyWith(_CallParticipant value, $Res Function(_CallParticipant) _then) = __$CallParticipantCopyWithImpl;
@override @useResult
$Res call({
 String id, String? phone, bool connected
});




}
/// @nodoc
class __$CallParticipantCopyWithImpl<$Res>
    implements _$CallParticipantCopyWith<$Res> {
  __$CallParticipantCopyWithImpl(this._self, this._then);

  final _CallParticipant _self;
  final $Res Function(_CallParticipant) _then;

/// Create a copy of CallParticipant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? phone = freezed,Object? connected = null,}) {
  return _then(_CallParticipant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
