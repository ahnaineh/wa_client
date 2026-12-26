// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChannelMessageCounts {

 int get serverId; List<ReactionCount> get reactions;/// Votes per option hash.
 List<ReactionCount> get votes; int? get forwards;
/// Create a copy of ChannelMessageCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelMessageCountsCopyWith<ChannelMessageCounts> get copyWith => _$ChannelMessageCountsCopyWithImpl<ChannelMessageCounts>(this as ChannelMessageCounts, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelMessageCounts&&(identical(other.serverId, serverId) || other.serverId == serverId)&&const DeepCollectionEquality().equals(other.reactions, reactions)&&const DeepCollectionEquality().equals(other.votes, votes)&&(identical(other.forwards, forwards) || other.forwards == forwards));
}


@override
int get hashCode => Object.hash(runtimeType,serverId,const DeepCollectionEquality().hash(reactions),const DeepCollectionEquality().hash(votes),forwards);

@override
String toString() {
  return 'ChannelMessageCounts(serverId: $serverId, reactions: $reactions, votes: $votes, forwards: $forwards)';
}


}

/// @nodoc
abstract mixin class $ChannelMessageCountsCopyWith<$Res>  {
  factory $ChannelMessageCountsCopyWith(ChannelMessageCounts value, $Res Function(ChannelMessageCounts) _then) = _$ChannelMessageCountsCopyWithImpl;
@useResult
$Res call({
 int serverId, List<ReactionCount> reactions, List<ReactionCount> votes, int? forwards
});




}
/// @nodoc
class _$ChannelMessageCountsCopyWithImpl<$Res>
    implements $ChannelMessageCountsCopyWith<$Res> {
  _$ChannelMessageCountsCopyWithImpl(this._self, this._then);

  final ChannelMessageCounts _self;
  final $Res Function(ChannelMessageCounts) _then;

/// Create a copy of ChannelMessageCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverId = null,Object? reactions = null,Object? votes = null,Object? forwards = freezed,}) {
  return _then(_self.copyWith(
serverId: null == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as int,reactions: null == reactions ? _self.reactions : reactions // ignore: cast_nullable_to_non_nullable
as List<ReactionCount>,votes: null == votes ? _self.votes : votes // ignore: cast_nullable_to_non_nullable
as List<ReactionCount>,forwards: freezed == forwards ? _self.forwards : forwards // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelMessageCounts].
extension ChannelMessageCountsPatterns on ChannelMessageCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelMessageCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelMessageCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelMessageCounts value)  $default,){
final _that = this;
switch (_that) {
case _ChannelMessageCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelMessageCounts value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelMessageCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int serverId,  List<ReactionCount> reactions,  List<ReactionCount> votes,  int? forwards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelMessageCounts() when $default != null:
return $default(_that.serverId,_that.reactions,_that.votes,_that.forwards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int serverId,  List<ReactionCount> reactions,  List<ReactionCount> votes,  int? forwards)  $default,) {final _that = this;
switch (_that) {
case _ChannelMessageCounts():
return $default(_that.serverId,_that.reactions,_that.votes,_that.forwards);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int serverId,  List<ReactionCount> reactions,  List<ReactionCount> votes,  int? forwards)?  $default,) {final _that = this;
switch (_that) {
case _ChannelMessageCounts() when $default != null:
return $default(_that.serverId,_that.reactions,_that.votes,_that.forwards);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelMessageCounts implements ChannelMessageCounts {
  const _ChannelMessageCounts({required this.serverId, required final  List<ReactionCount> reactions, required final  List<ReactionCount> votes, this.forwards}): _reactions = reactions,_votes = votes;
  

@override final  int serverId;
 final  List<ReactionCount> _reactions;
@override List<ReactionCount> get reactions {
  if (_reactions is EqualUnmodifiableListView) return _reactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reactions);
}

/// Votes per option hash.
 final  List<ReactionCount> _votes;
/// Votes per option hash.
@override List<ReactionCount> get votes {
  if (_votes is EqualUnmodifiableListView) return _votes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_votes);
}

@override final  int? forwards;

/// Create a copy of ChannelMessageCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelMessageCountsCopyWith<_ChannelMessageCounts> get copyWith => __$ChannelMessageCountsCopyWithImpl<_ChannelMessageCounts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelMessageCounts&&(identical(other.serverId, serverId) || other.serverId == serverId)&&const DeepCollectionEquality().equals(other._reactions, _reactions)&&const DeepCollectionEquality().equals(other._votes, _votes)&&(identical(other.forwards, forwards) || other.forwards == forwards));
}


@override
int get hashCode => Object.hash(runtimeType,serverId,const DeepCollectionEquality().hash(_reactions),const DeepCollectionEquality().hash(_votes),forwards);

@override
String toString() {
  return 'ChannelMessageCounts(serverId: $serverId, reactions: $reactions, votes: $votes, forwards: $forwards)';
}


}

/// @nodoc
abstract mixin class _$ChannelMessageCountsCopyWith<$Res> implements $ChannelMessageCountsCopyWith<$Res> {
  factory _$ChannelMessageCountsCopyWith(_ChannelMessageCounts value, $Res Function(_ChannelMessageCounts) _then) = __$ChannelMessageCountsCopyWithImpl;
@override @useResult
$Res call({
 int serverId, List<ReactionCount> reactions, List<ReactionCount> votes, int? forwards
});




}
/// @nodoc
class __$ChannelMessageCountsCopyWithImpl<$Res>
    implements _$ChannelMessageCountsCopyWith<$Res> {
  __$ChannelMessageCountsCopyWithImpl(this._self, this._then);

  final _ChannelMessageCounts _self;
  final $Res Function(_ChannelMessageCounts) _then;

/// Create a copy of ChannelMessageCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverId = null,Object? reactions = null,Object? votes = null,Object? forwards = freezed,}) {
  return _then(_ChannelMessageCounts(
serverId: null == serverId ? _self.serverId : serverId // ignore: cast_nullable_to_non_nullable
as int,reactions: null == reactions ? _self._reactions : reactions // ignore: cast_nullable_to_non_nullable
as List<ReactionCount>,votes: null == votes ? _self._votes : votes // ignore: cast_nullable_to_non_nullable
as List<ReactionCount>,forwards: freezed == forwards ? _self.forwards : forwards // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$ChatChange {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatChange()';
}


}

/// @nodoc
class $ChatChangeCopyWith<$Res>  {
$ChatChangeCopyWith(ChatChange _, $Res Function(ChatChange) __);
}


/// Adds pattern-matching-related methods to [ChatChange].
extension ChatChangePatterns on ChatChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChatChange_Pinned value)?  pinned,TResult Function( ChatChange_Muted value)?  muted,TResult Function( ChatChange_Archived value)?  archived,TResult Function( ChatChange_Locked value)?  locked,TResult Function( ChatChange_Read value)?  read,TResult Function( ChatChange_Cleared value)?  cleared,TResult Function( ChatChange_Deleted value)?  deleted,TResult Function( ChatChange_StatusMuted value)?  statusMuted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChatChange_Pinned() when pinned != null:
return pinned(_that);case ChatChange_Muted() when muted != null:
return muted(_that);case ChatChange_Archived() when archived != null:
return archived(_that);case ChatChange_Locked() when locked != null:
return locked(_that);case ChatChange_Read() when read != null:
return read(_that);case ChatChange_Cleared() when cleared != null:
return cleared(_that);case ChatChange_Deleted() when deleted != null:
return deleted(_that);case ChatChange_StatusMuted() when statusMuted != null:
return statusMuted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChatChange_Pinned value)  pinned,required TResult Function( ChatChange_Muted value)  muted,required TResult Function( ChatChange_Archived value)  archived,required TResult Function( ChatChange_Locked value)  locked,required TResult Function( ChatChange_Read value)  read,required TResult Function( ChatChange_Cleared value)  cleared,required TResult Function( ChatChange_Deleted value)  deleted,required TResult Function( ChatChange_StatusMuted value)  statusMuted,}){
final _that = this;
switch (_that) {
case ChatChange_Pinned():
return pinned(_that);case ChatChange_Muted():
return muted(_that);case ChatChange_Archived():
return archived(_that);case ChatChange_Locked():
return locked(_that);case ChatChange_Read():
return read(_that);case ChatChange_Cleared():
return cleared(_that);case ChatChange_Deleted():
return deleted(_that);case ChatChange_StatusMuted():
return statusMuted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChatChange_Pinned value)?  pinned,TResult? Function( ChatChange_Muted value)?  muted,TResult? Function( ChatChange_Archived value)?  archived,TResult? Function( ChatChange_Locked value)?  locked,TResult? Function( ChatChange_Read value)?  read,TResult? Function( ChatChange_Cleared value)?  cleared,TResult? Function( ChatChange_Deleted value)?  deleted,TResult? Function( ChatChange_StatusMuted value)?  statusMuted,}){
final _that = this;
switch (_that) {
case ChatChange_Pinned() when pinned != null:
return pinned(_that);case ChatChange_Muted() when muted != null:
return muted(_that);case ChatChange_Archived() when archived != null:
return archived(_that);case ChatChange_Locked() when locked != null:
return locked(_that);case ChatChange_Read() when read != null:
return read(_that);case ChatChange_Cleared() when cleared != null:
return cleared(_that);case ChatChange_Deleted() when deleted != null:
return deleted(_that);case ChatChange_StatusMuted() when statusMuted != null:
return statusMuted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool pinned)?  pinned,TResult Function( bool muted,  DateTime? until)?  muted,TResult Function( bool archived)?  archived,TResult Function( bool locked)?  locked,TResult Function( bool read)?  read,TResult Function()?  cleared,TResult Function()?  deleted,TResult Function( bool muted)?  statusMuted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChatChange_Pinned() when pinned != null:
return pinned(_that.pinned);case ChatChange_Muted() when muted != null:
return muted(_that.muted,_that.until);case ChatChange_Archived() when archived != null:
return archived(_that.archived);case ChatChange_Locked() when locked != null:
return locked(_that.locked);case ChatChange_Read() when read != null:
return read(_that.read);case ChatChange_Cleared() when cleared != null:
return cleared();case ChatChange_Deleted() when deleted != null:
return deleted();case ChatChange_StatusMuted() when statusMuted != null:
return statusMuted(_that.muted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool pinned)  pinned,required TResult Function( bool muted,  DateTime? until)  muted,required TResult Function( bool archived)  archived,required TResult Function( bool locked)  locked,required TResult Function( bool read)  read,required TResult Function()  cleared,required TResult Function()  deleted,required TResult Function( bool muted)  statusMuted,}) {final _that = this;
switch (_that) {
case ChatChange_Pinned():
return pinned(_that.pinned);case ChatChange_Muted():
return muted(_that.muted,_that.until);case ChatChange_Archived():
return archived(_that.archived);case ChatChange_Locked():
return locked(_that.locked);case ChatChange_Read():
return read(_that.read);case ChatChange_Cleared():
return cleared();case ChatChange_Deleted():
return deleted();case ChatChange_StatusMuted():
return statusMuted(_that.muted);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool pinned)?  pinned,TResult? Function( bool muted,  DateTime? until)?  muted,TResult? Function( bool archived)?  archived,TResult? Function( bool locked)?  locked,TResult? Function( bool read)?  read,TResult? Function()?  cleared,TResult? Function()?  deleted,TResult? Function( bool muted)?  statusMuted,}) {final _that = this;
switch (_that) {
case ChatChange_Pinned() when pinned != null:
return pinned(_that.pinned);case ChatChange_Muted() when muted != null:
return muted(_that.muted,_that.until);case ChatChange_Archived() when archived != null:
return archived(_that.archived);case ChatChange_Locked() when locked != null:
return locked(_that.locked);case ChatChange_Read() when read != null:
return read(_that.read);case ChatChange_Cleared() when cleared != null:
return cleared();case ChatChange_Deleted() when deleted != null:
return deleted();case ChatChange_StatusMuted() when statusMuted != null:
return statusMuted(_that.muted);case _:
  return null;

}
}

}

/// @nodoc


class ChatChange_Pinned extends ChatChange {
  const ChatChange_Pinned({required this.pinned}): super._();
  

 final  bool pinned;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatChange_PinnedCopyWith<ChatChange_Pinned> get copyWith => _$ChatChange_PinnedCopyWithImpl<ChatChange_Pinned>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange_Pinned&&(identical(other.pinned, pinned) || other.pinned == pinned));
}


@override
int get hashCode => Object.hash(runtimeType,pinned);

@override
String toString() {
  return 'ChatChange.pinned(pinned: $pinned)';
}


}

/// @nodoc
abstract mixin class $ChatChange_PinnedCopyWith<$Res> implements $ChatChangeCopyWith<$Res> {
  factory $ChatChange_PinnedCopyWith(ChatChange_Pinned value, $Res Function(ChatChange_Pinned) _then) = _$ChatChange_PinnedCopyWithImpl;
@useResult
$Res call({
 bool pinned
});




}
/// @nodoc
class _$ChatChange_PinnedCopyWithImpl<$Res>
    implements $ChatChange_PinnedCopyWith<$Res> {
  _$ChatChange_PinnedCopyWithImpl(this._self, this._then);

  final ChatChange_Pinned _self;
  final $Res Function(ChatChange_Pinned) _then;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pinned = null,}) {
  return _then(ChatChange_Pinned(
pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ChatChange_Muted extends ChatChange {
  const ChatChange_Muted({required this.muted, this.until}): super._();
  

 final  bool muted;
 final  DateTime? until;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatChange_MutedCopyWith<ChatChange_Muted> get copyWith => _$ChatChange_MutedCopyWithImpl<ChatChange_Muted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange_Muted&&(identical(other.muted, muted) || other.muted == muted)&&(identical(other.until, until) || other.until == until));
}


@override
int get hashCode => Object.hash(runtimeType,muted,until);

@override
String toString() {
  return 'ChatChange.muted(muted: $muted, until: $until)';
}


}

/// @nodoc
abstract mixin class $ChatChange_MutedCopyWith<$Res> implements $ChatChangeCopyWith<$Res> {
  factory $ChatChange_MutedCopyWith(ChatChange_Muted value, $Res Function(ChatChange_Muted) _then) = _$ChatChange_MutedCopyWithImpl;
@useResult
$Res call({
 bool muted, DateTime? until
});




}
/// @nodoc
class _$ChatChange_MutedCopyWithImpl<$Res>
    implements $ChatChange_MutedCopyWith<$Res> {
  _$ChatChange_MutedCopyWithImpl(this._self, this._then);

  final ChatChange_Muted _self;
  final $Res Function(ChatChange_Muted) _then;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? muted = null,Object? until = freezed,}) {
  return _then(ChatChange_Muted(
muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class ChatChange_Archived extends ChatChange {
  const ChatChange_Archived({required this.archived}): super._();
  

 final  bool archived;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatChange_ArchivedCopyWith<ChatChange_Archived> get copyWith => _$ChatChange_ArchivedCopyWithImpl<ChatChange_Archived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange_Archived&&(identical(other.archived, archived) || other.archived == archived));
}


@override
int get hashCode => Object.hash(runtimeType,archived);

@override
String toString() {
  return 'ChatChange.archived(archived: $archived)';
}


}

/// @nodoc
abstract mixin class $ChatChange_ArchivedCopyWith<$Res> implements $ChatChangeCopyWith<$Res> {
  factory $ChatChange_ArchivedCopyWith(ChatChange_Archived value, $Res Function(ChatChange_Archived) _then) = _$ChatChange_ArchivedCopyWithImpl;
@useResult
$Res call({
 bool archived
});




}
/// @nodoc
class _$ChatChange_ArchivedCopyWithImpl<$Res>
    implements $ChatChange_ArchivedCopyWith<$Res> {
  _$ChatChange_ArchivedCopyWithImpl(this._self, this._then);

  final ChatChange_Archived _self;
  final $Res Function(ChatChange_Archived) _then;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? archived = null,}) {
  return _then(ChatChange_Archived(
archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ChatChange_Locked extends ChatChange {
  const ChatChange_Locked({required this.locked}): super._();
  

 final  bool locked;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatChange_LockedCopyWith<ChatChange_Locked> get copyWith => _$ChatChange_LockedCopyWithImpl<ChatChange_Locked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange_Locked&&(identical(other.locked, locked) || other.locked == locked));
}


@override
int get hashCode => Object.hash(runtimeType,locked);

@override
String toString() {
  return 'ChatChange.locked(locked: $locked)';
}


}

/// @nodoc
abstract mixin class $ChatChange_LockedCopyWith<$Res> implements $ChatChangeCopyWith<$Res> {
  factory $ChatChange_LockedCopyWith(ChatChange_Locked value, $Res Function(ChatChange_Locked) _then) = _$ChatChange_LockedCopyWithImpl;
@useResult
$Res call({
 bool locked
});




}
/// @nodoc
class _$ChatChange_LockedCopyWithImpl<$Res>
    implements $ChatChange_LockedCopyWith<$Res> {
  _$ChatChange_LockedCopyWithImpl(this._self, this._then);

  final ChatChange_Locked _self;
  final $Res Function(ChatChange_Locked) _then;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? locked = null,}) {
  return _then(ChatChange_Locked(
locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ChatChange_Read extends ChatChange {
  const ChatChange_Read({required this.read}): super._();
  

 final  bool read;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatChange_ReadCopyWith<ChatChange_Read> get copyWith => _$ChatChange_ReadCopyWithImpl<ChatChange_Read>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange_Read&&(identical(other.read, read) || other.read == read));
}


@override
int get hashCode => Object.hash(runtimeType,read);

@override
String toString() {
  return 'ChatChange.read(read: $read)';
}


}

/// @nodoc
abstract mixin class $ChatChange_ReadCopyWith<$Res> implements $ChatChangeCopyWith<$Res> {
  factory $ChatChange_ReadCopyWith(ChatChange_Read value, $Res Function(ChatChange_Read) _then) = _$ChatChange_ReadCopyWithImpl;
@useResult
$Res call({
 bool read
});




}
/// @nodoc
class _$ChatChange_ReadCopyWithImpl<$Res>
    implements $ChatChange_ReadCopyWith<$Res> {
  _$ChatChange_ReadCopyWithImpl(this._self, this._then);

  final ChatChange_Read _self;
  final $Res Function(ChatChange_Read) _then;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? read = null,}) {
  return _then(ChatChange_Read(
read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ChatChange_Cleared extends ChatChange {
  const ChatChange_Cleared(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange_Cleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatChange.cleared()';
}


}




/// @nodoc


class ChatChange_Deleted extends ChatChange {
  const ChatChange_Deleted(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange_Deleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatChange.deleted()';
}


}




/// @nodoc


class ChatChange_StatusMuted extends ChatChange {
  const ChatChange_StatusMuted({required this.muted}): super._();
  

 final  bool muted;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatChange_StatusMutedCopyWith<ChatChange_StatusMuted> get copyWith => _$ChatChange_StatusMutedCopyWithImpl<ChatChange_StatusMuted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatChange_StatusMuted&&(identical(other.muted, muted) || other.muted == muted));
}


@override
int get hashCode => Object.hash(runtimeType,muted);

@override
String toString() {
  return 'ChatChange.statusMuted(muted: $muted)';
}


}

/// @nodoc
abstract mixin class $ChatChange_StatusMutedCopyWith<$Res> implements $ChatChangeCopyWith<$Res> {
  factory $ChatChange_StatusMutedCopyWith(ChatChange_StatusMuted value, $Res Function(ChatChange_StatusMuted) _then) = _$ChatChange_StatusMutedCopyWithImpl;
@useResult
$Res call({
 bool muted
});




}
/// @nodoc
class _$ChatChange_StatusMutedCopyWithImpl<$Res>
    implements $ChatChange_StatusMutedCopyWith<$Res> {
  _$ChatChange_StatusMutedCopyWithImpl(this._self, this._then);

  final ChatChange_StatusMuted _self;
  final $Res Function(ChatChange_StatusMuted) _then;

/// Create a copy of ChatChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? muted = null,}) {
  return _then(ChatChange_StatusMuted(
muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$GroupChange {

 String get group;/// Who did it.
 String? get author; DateTime get timestamp; GroupChangeKind get kind;
/// Create a copy of GroupChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeCopyWith<GroupChange> get copyWith => _$GroupChangeCopyWithImpl<GroupChange>(this as GroupChange, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChange&&(identical(other.group, group) || other.group == group)&&(identical(other.author, author) || other.author == author)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode => Object.hash(runtimeType,group,author,timestamp,kind);

@override
String toString() {
  return 'GroupChange(group: $group, author: $author, timestamp: $timestamp, kind: $kind)';
}


}

/// @nodoc
abstract mixin class $GroupChangeCopyWith<$Res>  {
  factory $GroupChangeCopyWith(GroupChange value, $Res Function(GroupChange) _then) = _$GroupChangeCopyWithImpl;
@useResult
$Res call({
 String group, String? author, DateTime timestamp, GroupChangeKind kind
});


$GroupChangeKindCopyWith<$Res> get kind;

}
/// @nodoc
class _$GroupChangeCopyWithImpl<$Res>
    implements $GroupChangeCopyWith<$Res> {
  _$GroupChangeCopyWithImpl(this._self, this._then);

  final GroupChange _self;
  final $Res Function(GroupChange) _then;

/// Create a copy of GroupChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group = null,Object? author = freezed,Object? timestamp = null,Object? kind = null,}) {
  return _then(_self.copyWith(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GroupChangeKind,
  ));
}
/// Create a copy of GroupChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GroupChangeKindCopyWith<$Res> get kind {
  
  return $GroupChangeKindCopyWith<$Res>(_self.kind, (value) {
    return _then(_self.copyWith(kind: value));
  });
}
}


/// Adds pattern-matching-related methods to [GroupChange].
extension GroupChangePatterns on GroupChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupChange value)  $default,){
final _that = this;
switch (_that) {
case _GroupChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupChange value)?  $default,){
final _that = this;
switch (_that) {
case _GroupChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String group,  String? author,  DateTime timestamp,  GroupChangeKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupChange() when $default != null:
return $default(_that.group,_that.author,_that.timestamp,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String group,  String? author,  DateTime timestamp,  GroupChangeKind kind)  $default,) {final _that = this;
switch (_that) {
case _GroupChange():
return $default(_that.group,_that.author,_that.timestamp,_that.kind);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String group,  String? author,  DateTime timestamp,  GroupChangeKind kind)?  $default,) {final _that = this;
switch (_that) {
case _GroupChange() when $default != null:
return $default(_that.group,_that.author,_that.timestamp,_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class _GroupChange implements GroupChange {
  const _GroupChange({required this.group, this.author, required this.timestamp, required this.kind});
  

@override final  String group;
/// Who did it.
@override final  String? author;
@override final  DateTime timestamp;
@override final  GroupChangeKind kind;

/// Create a copy of GroupChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupChangeCopyWith<_GroupChange> get copyWith => __$GroupChangeCopyWithImpl<_GroupChange>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupChange&&(identical(other.group, group) || other.group == group)&&(identical(other.author, author) || other.author == author)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode => Object.hash(runtimeType,group,author,timestamp,kind);

@override
String toString() {
  return 'GroupChange(group: $group, author: $author, timestamp: $timestamp, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$GroupChangeCopyWith<$Res> implements $GroupChangeCopyWith<$Res> {
  factory _$GroupChangeCopyWith(_GroupChange value, $Res Function(_GroupChange) _then) = __$GroupChangeCopyWithImpl;
@override @useResult
$Res call({
 String group, String? author, DateTime timestamp, GroupChangeKind kind
});


@override $GroupChangeKindCopyWith<$Res> get kind;

}
/// @nodoc
class __$GroupChangeCopyWithImpl<$Res>
    implements _$GroupChangeCopyWith<$Res> {
  __$GroupChangeCopyWithImpl(this._self, this._then);

  final _GroupChange _self;
  final $Res Function(_GroupChange) _then;

/// Create a copy of GroupChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group = null,Object? author = freezed,Object? timestamp = null,Object? kind = null,}) {
  return _then(_GroupChange(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GroupChangeKind,
  ));
}

/// Create a copy of GroupChange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GroupChangeKindCopyWith<$Res> get kind {
  
  return $GroupChangeKindCopyWith<$Res>(_self.kind, (value) {
    return _then(_self.copyWith(kind: value));
  });
}
}

/// @nodoc
mixin _$GroupChangeKind {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupChangeKind()';
}


}

/// @nodoc
class $GroupChangeKindCopyWith<$Res>  {
$GroupChangeKindCopyWith(GroupChangeKind _, $Res Function(GroupChangeKind) __);
}


/// Adds pattern-matching-related methods to [GroupChangeKind].
extension GroupChangeKindPatterns on GroupChangeKind {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GroupChangeKind_Added value)?  added,TResult Function( GroupChangeKind_Removed value)?  removed,TResult Function( GroupChangeKind_Promoted value)?  promoted,TResult Function( GroupChangeKind_Demoted value)?  demoted,TResult Function( GroupChangeKind_Renamed value)?  renamed,TResult Function( GroupChangeKind_Described value)?  described,TResult Function( GroupChangeKind_InfoLocked value)?  infoLocked,TResult Function( GroupChangeKind_AdminsOnly value)?  adminsOnly,TResult Function( GroupChangeKind_Disappearing value)?  disappearing,TResult Function( GroupChangeKind_ApprovalRequired value)?  approvalRequired,TResult Function( GroupChangeKind_JoinRequested value)?  joinRequested,TResult Function( GroupChangeKind_JoinRequestWithdrawn value)?  joinRequestWithdrawn,TResult Function( GroupChangeKind_AddingRestricted value)?  addingRestricted,TResult Function( GroupChangeKind_InviteLink value)?  inviteLink,TResult Function( GroupChangeKind_Created value)?  created,TResult Function( GroupChangeKind_Deleted value)?  deleted,TResult Function( GroupChangeKind_LinksChanged value)?  linksChanged,TResult Function( GroupChangeKind_Suspended value)?  suspended,TResult Function( GroupChangeKind_Other value)?  other,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GroupChangeKind_Added() when added != null:
return added(_that);case GroupChangeKind_Removed() when removed != null:
return removed(_that);case GroupChangeKind_Promoted() when promoted != null:
return promoted(_that);case GroupChangeKind_Demoted() when demoted != null:
return demoted(_that);case GroupChangeKind_Renamed() when renamed != null:
return renamed(_that);case GroupChangeKind_Described() when described != null:
return described(_that);case GroupChangeKind_InfoLocked() when infoLocked != null:
return infoLocked(_that);case GroupChangeKind_AdminsOnly() when adminsOnly != null:
return adminsOnly(_that);case GroupChangeKind_Disappearing() when disappearing != null:
return disappearing(_that);case GroupChangeKind_ApprovalRequired() when approvalRequired != null:
return approvalRequired(_that);case GroupChangeKind_JoinRequested() when joinRequested != null:
return joinRequested(_that);case GroupChangeKind_JoinRequestWithdrawn() when joinRequestWithdrawn != null:
return joinRequestWithdrawn(_that);case GroupChangeKind_AddingRestricted() when addingRestricted != null:
return addingRestricted(_that);case GroupChangeKind_InviteLink() when inviteLink != null:
return inviteLink(_that);case GroupChangeKind_Created() when created != null:
return created(_that);case GroupChangeKind_Deleted() when deleted != null:
return deleted(_that);case GroupChangeKind_LinksChanged() when linksChanged != null:
return linksChanged(_that);case GroupChangeKind_Suspended() when suspended != null:
return suspended(_that);case GroupChangeKind_Other() when other != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GroupChangeKind_Added value)  added,required TResult Function( GroupChangeKind_Removed value)  removed,required TResult Function( GroupChangeKind_Promoted value)  promoted,required TResult Function( GroupChangeKind_Demoted value)  demoted,required TResult Function( GroupChangeKind_Renamed value)  renamed,required TResult Function( GroupChangeKind_Described value)  described,required TResult Function( GroupChangeKind_InfoLocked value)  infoLocked,required TResult Function( GroupChangeKind_AdminsOnly value)  adminsOnly,required TResult Function( GroupChangeKind_Disappearing value)  disappearing,required TResult Function( GroupChangeKind_ApprovalRequired value)  approvalRequired,required TResult Function( GroupChangeKind_JoinRequested value)  joinRequested,required TResult Function( GroupChangeKind_JoinRequestWithdrawn value)  joinRequestWithdrawn,required TResult Function( GroupChangeKind_AddingRestricted value)  addingRestricted,required TResult Function( GroupChangeKind_InviteLink value)  inviteLink,required TResult Function( GroupChangeKind_Created value)  created,required TResult Function( GroupChangeKind_Deleted value)  deleted,required TResult Function( GroupChangeKind_LinksChanged value)  linksChanged,required TResult Function( GroupChangeKind_Suspended value)  suspended,required TResult Function( GroupChangeKind_Other value)  other,}){
final _that = this;
switch (_that) {
case GroupChangeKind_Added():
return added(_that);case GroupChangeKind_Removed():
return removed(_that);case GroupChangeKind_Promoted():
return promoted(_that);case GroupChangeKind_Demoted():
return demoted(_that);case GroupChangeKind_Renamed():
return renamed(_that);case GroupChangeKind_Described():
return described(_that);case GroupChangeKind_InfoLocked():
return infoLocked(_that);case GroupChangeKind_AdminsOnly():
return adminsOnly(_that);case GroupChangeKind_Disappearing():
return disappearing(_that);case GroupChangeKind_ApprovalRequired():
return approvalRequired(_that);case GroupChangeKind_JoinRequested():
return joinRequested(_that);case GroupChangeKind_JoinRequestWithdrawn():
return joinRequestWithdrawn(_that);case GroupChangeKind_AddingRestricted():
return addingRestricted(_that);case GroupChangeKind_InviteLink():
return inviteLink(_that);case GroupChangeKind_Created():
return created(_that);case GroupChangeKind_Deleted():
return deleted(_that);case GroupChangeKind_LinksChanged():
return linksChanged(_that);case GroupChangeKind_Suspended():
return suspended(_that);case GroupChangeKind_Other():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GroupChangeKind_Added value)?  added,TResult? Function( GroupChangeKind_Removed value)?  removed,TResult? Function( GroupChangeKind_Promoted value)?  promoted,TResult? Function( GroupChangeKind_Demoted value)?  demoted,TResult? Function( GroupChangeKind_Renamed value)?  renamed,TResult? Function( GroupChangeKind_Described value)?  described,TResult? Function( GroupChangeKind_InfoLocked value)?  infoLocked,TResult? Function( GroupChangeKind_AdminsOnly value)?  adminsOnly,TResult? Function( GroupChangeKind_Disappearing value)?  disappearing,TResult? Function( GroupChangeKind_ApprovalRequired value)?  approvalRequired,TResult? Function( GroupChangeKind_JoinRequested value)?  joinRequested,TResult? Function( GroupChangeKind_JoinRequestWithdrawn value)?  joinRequestWithdrawn,TResult? Function( GroupChangeKind_AddingRestricted value)?  addingRestricted,TResult? Function( GroupChangeKind_InviteLink value)?  inviteLink,TResult? Function( GroupChangeKind_Created value)?  created,TResult? Function( GroupChangeKind_Deleted value)?  deleted,TResult? Function( GroupChangeKind_LinksChanged value)?  linksChanged,TResult? Function( GroupChangeKind_Suspended value)?  suspended,TResult? Function( GroupChangeKind_Other value)?  other,}){
final _that = this;
switch (_that) {
case GroupChangeKind_Added() when added != null:
return added(_that);case GroupChangeKind_Removed() when removed != null:
return removed(_that);case GroupChangeKind_Promoted() when promoted != null:
return promoted(_that);case GroupChangeKind_Demoted() when demoted != null:
return demoted(_that);case GroupChangeKind_Renamed() when renamed != null:
return renamed(_that);case GroupChangeKind_Described() when described != null:
return described(_that);case GroupChangeKind_InfoLocked() when infoLocked != null:
return infoLocked(_that);case GroupChangeKind_AdminsOnly() when adminsOnly != null:
return adminsOnly(_that);case GroupChangeKind_Disappearing() when disappearing != null:
return disappearing(_that);case GroupChangeKind_ApprovalRequired() when approvalRequired != null:
return approvalRequired(_that);case GroupChangeKind_JoinRequested() when joinRequested != null:
return joinRequested(_that);case GroupChangeKind_JoinRequestWithdrawn() when joinRequestWithdrawn != null:
return joinRequestWithdrawn(_that);case GroupChangeKind_AddingRestricted() when addingRestricted != null:
return addingRestricted(_that);case GroupChangeKind_InviteLink() when inviteLink != null:
return inviteLink(_that);case GroupChangeKind_Created() when created != null:
return created(_that);case GroupChangeKind_Deleted() when deleted != null:
return deleted(_that);case GroupChangeKind_LinksChanged() when linksChanged != null:
return linksChanged(_that);case GroupChangeKind_Suspended() when suspended != null:
return suspended(_that);case GroupChangeKind_Other() when other != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<String> members)?  added,TResult Function( List<String> members)?  removed,TResult Function( List<String> members)?  promoted,TResult Function( List<String> members)?  demoted,TResult Function( String name)?  renamed,TResult Function( String? description)?  described,TResult Function( bool locked)?  infoLocked,TResult Function( bool enabled)?  adminsOnly,TResult Function( int seconds)?  disappearing,TResult Function( bool enabled)?  approvalRequired,TResult Function( List<String> members)?  joinRequested,TResult Function( List<String> members)?  joinRequestWithdrawn,TResult Function( bool adminsOnly)?  addingRestricted,TResult Function( String? code)?  inviteLink,TResult Function()?  created,TResult Function( String? reason)?  deleted,TResult Function()?  linksChanged,TResult Function( bool suspended)?  suspended,TResult Function( String kind,  String json)?  other,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GroupChangeKind_Added() when added != null:
return added(_that.members);case GroupChangeKind_Removed() when removed != null:
return removed(_that.members);case GroupChangeKind_Promoted() when promoted != null:
return promoted(_that.members);case GroupChangeKind_Demoted() when demoted != null:
return demoted(_that.members);case GroupChangeKind_Renamed() when renamed != null:
return renamed(_that.name);case GroupChangeKind_Described() when described != null:
return described(_that.description);case GroupChangeKind_InfoLocked() when infoLocked != null:
return infoLocked(_that.locked);case GroupChangeKind_AdminsOnly() when adminsOnly != null:
return adminsOnly(_that.enabled);case GroupChangeKind_Disappearing() when disappearing != null:
return disappearing(_that.seconds);case GroupChangeKind_ApprovalRequired() when approvalRequired != null:
return approvalRequired(_that.enabled);case GroupChangeKind_JoinRequested() when joinRequested != null:
return joinRequested(_that.members);case GroupChangeKind_JoinRequestWithdrawn() when joinRequestWithdrawn != null:
return joinRequestWithdrawn(_that.members);case GroupChangeKind_AddingRestricted() when addingRestricted != null:
return addingRestricted(_that.adminsOnly);case GroupChangeKind_InviteLink() when inviteLink != null:
return inviteLink(_that.code);case GroupChangeKind_Created() when created != null:
return created();case GroupChangeKind_Deleted() when deleted != null:
return deleted(_that.reason);case GroupChangeKind_LinksChanged() when linksChanged != null:
return linksChanged();case GroupChangeKind_Suspended() when suspended != null:
return suspended(_that.suspended);case GroupChangeKind_Other() when other != null:
return other(_that.kind,_that.json);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<String> members)  added,required TResult Function( List<String> members)  removed,required TResult Function( List<String> members)  promoted,required TResult Function( List<String> members)  demoted,required TResult Function( String name)  renamed,required TResult Function( String? description)  described,required TResult Function( bool locked)  infoLocked,required TResult Function( bool enabled)  adminsOnly,required TResult Function( int seconds)  disappearing,required TResult Function( bool enabled)  approvalRequired,required TResult Function( List<String> members)  joinRequested,required TResult Function( List<String> members)  joinRequestWithdrawn,required TResult Function( bool adminsOnly)  addingRestricted,required TResult Function( String? code)  inviteLink,required TResult Function()  created,required TResult Function( String? reason)  deleted,required TResult Function()  linksChanged,required TResult Function( bool suspended)  suspended,required TResult Function( String kind,  String json)  other,}) {final _that = this;
switch (_that) {
case GroupChangeKind_Added():
return added(_that.members);case GroupChangeKind_Removed():
return removed(_that.members);case GroupChangeKind_Promoted():
return promoted(_that.members);case GroupChangeKind_Demoted():
return demoted(_that.members);case GroupChangeKind_Renamed():
return renamed(_that.name);case GroupChangeKind_Described():
return described(_that.description);case GroupChangeKind_InfoLocked():
return infoLocked(_that.locked);case GroupChangeKind_AdminsOnly():
return adminsOnly(_that.enabled);case GroupChangeKind_Disappearing():
return disappearing(_that.seconds);case GroupChangeKind_ApprovalRequired():
return approvalRequired(_that.enabled);case GroupChangeKind_JoinRequested():
return joinRequested(_that.members);case GroupChangeKind_JoinRequestWithdrawn():
return joinRequestWithdrawn(_that.members);case GroupChangeKind_AddingRestricted():
return addingRestricted(_that.adminsOnly);case GroupChangeKind_InviteLink():
return inviteLink(_that.code);case GroupChangeKind_Created():
return created();case GroupChangeKind_Deleted():
return deleted(_that.reason);case GroupChangeKind_LinksChanged():
return linksChanged();case GroupChangeKind_Suspended():
return suspended(_that.suspended);case GroupChangeKind_Other():
return other(_that.kind,_that.json);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<String> members)?  added,TResult? Function( List<String> members)?  removed,TResult? Function( List<String> members)?  promoted,TResult? Function( List<String> members)?  demoted,TResult? Function( String name)?  renamed,TResult? Function( String? description)?  described,TResult? Function( bool locked)?  infoLocked,TResult? Function( bool enabled)?  adminsOnly,TResult? Function( int seconds)?  disappearing,TResult? Function( bool enabled)?  approvalRequired,TResult? Function( List<String> members)?  joinRequested,TResult? Function( List<String> members)?  joinRequestWithdrawn,TResult? Function( bool adminsOnly)?  addingRestricted,TResult? Function( String? code)?  inviteLink,TResult? Function()?  created,TResult? Function( String? reason)?  deleted,TResult? Function()?  linksChanged,TResult? Function( bool suspended)?  suspended,TResult? Function( String kind,  String json)?  other,}) {final _that = this;
switch (_that) {
case GroupChangeKind_Added() when added != null:
return added(_that.members);case GroupChangeKind_Removed() when removed != null:
return removed(_that.members);case GroupChangeKind_Promoted() when promoted != null:
return promoted(_that.members);case GroupChangeKind_Demoted() when demoted != null:
return demoted(_that.members);case GroupChangeKind_Renamed() when renamed != null:
return renamed(_that.name);case GroupChangeKind_Described() when described != null:
return described(_that.description);case GroupChangeKind_InfoLocked() when infoLocked != null:
return infoLocked(_that.locked);case GroupChangeKind_AdminsOnly() when adminsOnly != null:
return adminsOnly(_that.enabled);case GroupChangeKind_Disappearing() when disappearing != null:
return disappearing(_that.seconds);case GroupChangeKind_ApprovalRequired() when approvalRequired != null:
return approvalRequired(_that.enabled);case GroupChangeKind_JoinRequested() when joinRequested != null:
return joinRequested(_that.members);case GroupChangeKind_JoinRequestWithdrawn() when joinRequestWithdrawn != null:
return joinRequestWithdrawn(_that.members);case GroupChangeKind_AddingRestricted() when addingRestricted != null:
return addingRestricted(_that.adminsOnly);case GroupChangeKind_InviteLink() when inviteLink != null:
return inviteLink(_that.code);case GroupChangeKind_Created() when created != null:
return created();case GroupChangeKind_Deleted() when deleted != null:
return deleted(_that.reason);case GroupChangeKind_LinksChanged() when linksChanged != null:
return linksChanged();case GroupChangeKind_Suspended() when suspended != null:
return suspended(_that.suspended);case GroupChangeKind_Other() when other != null:
return other(_that.kind,_that.json);case _:
  return null;

}
}

}

/// @nodoc


class GroupChangeKind_Added extends GroupChangeKind {
  const GroupChangeKind_Added({required final  List<String> members}): _members = members,super._();
  

 final  List<String> _members;
 List<String> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_AddedCopyWith<GroupChangeKind_Added> get copyWith => _$GroupChangeKind_AddedCopyWithImpl<GroupChangeKind_Added>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Added&&const DeepCollectionEquality().equals(other._members, _members));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_members));

@override
String toString() {
  return 'GroupChangeKind.added(members: $members)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_AddedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_AddedCopyWith(GroupChangeKind_Added value, $Res Function(GroupChangeKind_Added) _then) = _$GroupChangeKind_AddedCopyWithImpl;
@useResult
$Res call({
 List<String> members
});




}
/// @nodoc
class _$GroupChangeKind_AddedCopyWithImpl<$Res>
    implements $GroupChangeKind_AddedCopyWith<$Res> {
  _$GroupChangeKind_AddedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Added _self;
  final $Res Function(GroupChangeKind_Added) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? members = null,}) {
  return _then(GroupChangeKind_Added(
members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class GroupChangeKind_Removed extends GroupChangeKind {
  const GroupChangeKind_Removed({required final  List<String> members}): _members = members,super._();
  

 final  List<String> _members;
 List<String> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_RemovedCopyWith<GroupChangeKind_Removed> get copyWith => _$GroupChangeKind_RemovedCopyWithImpl<GroupChangeKind_Removed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Removed&&const DeepCollectionEquality().equals(other._members, _members));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_members));

@override
String toString() {
  return 'GroupChangeKind.removed(members: $members)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_RemovedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_RemovedCopyWith(GroupChangeKind_Removed value, $Res Function(GroupChangeKind_Removed) _then) = _$GroupChangeKind_RemovedCopyWithImpl;
@useResult
$Res call({
 List<String> members
});




}
/// @nodoc
class _$GroupChangeKind_RemovedCopyWithImpl<$Res>
    implements $GroupChangeKind_RemovedCopyWith<$Res> {
  _$GroupChangeKind_RemovedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Removed _self;
  final $Res Function(GroupChangeKind_Removed) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? members = null,}) {
  return _then(GroupChangeKind_Removed(
members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class GroupChangeKind_Promoted extends GroupChangeKind {
  const GroupChangeKind_Promoted({required final  List<String> members}): _members = members,super._();
  

 final  List<String> _members;
 List<String> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_PromotedCopyWith<GroupChangeKind_Promoted> get copyWith => _$GroupChangeKind_PromotedCopyWithImpl<GroupChangeKind_Promoted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Promoted&&const DeepCollectionEquality().equals(other._members, _members));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_members));

@override
String toString() {
  return 'GroupChangeKind.promoted(members: $members)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_PromotedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_PromotedCopyWith(GroupChangeKind_Promoted value, $Res Function(GroupChangeKind_Promoted) _then) = _$GroupChangeKind_PromotedCopyWithImpl;
@useResult
$Res call({
 List<String> members
});




}
/// @nodoc
class _$GroupChangeKind_PromotedCopyWithImpl<$Res>
    implements $GroupChangeKind_PromotedCopyWith<$Res> {
  _$GroupChangeKind_PromotedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Promoted _self;
  final $Res Function(GroupChangeKind_Promoted) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? members = null,}) {
  return _then(GroupChangeKind_Promoted(
members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class GroupChangeKind_Demoted extends GroupChangeKind {
  const GroupChangeKind_Demoted({required final  List<String> members}): _members = members,super._();
  

 final  List<String> _members;
 List<String> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_DemotedCopyWith<GroupChangeKind_Demoted> get copyWith => _$GroupChangeKind_DemotedCopyWithImpl<GroupChangeKind_Demoted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Demoted&&const DeepCollectionEquality().equals(other._members, _members));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_members));

@override
String toString() {
  return 'GroupChangeKind.demoted(members: $members)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_DemotedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_DemotedCopyWith(GroupChangeKind_Demoted value, $Res Function(GroupChangeKind_Demoted) _then) = _$GroupChangeKind_DemotedCopyWithImpl;
@useResult
$Res call({
 List<String> members
});




}
/// @nodoc
class _$GroupChangeKind_DemotedCopyWithImpl<$Res>
    implements $GroupChangeKind_DemotedCopyWith<$Res> {
  _$GroupChangeKind_DemotedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Demoted _self;
  final $Res Function(GroupChangeKind_Demoted) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? members = null,}) {
  return _then(GroupChangeKind_Demoted(
members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class GroupChangeKind_Renamed extends GroupChangeKind {
  const GroupChangeKind_Renamed({required this.name}): super._();
  

 final  String name;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_RenamedCopyWith<GroupChangeKind_Renamed> get copyWith => _$GroupChangeKind_RenamedCopyWithImpl<GroupChangeKind_Renamed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Renamed&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'GroupChangeKind.renamed(name: $name)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_RenamedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_RenamedCopyWith(GroupChangeKind_Renamed value, $Res Function(GroupChangeKind_Renamed) _then) = _$GroupChangeKind_RenamedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$GroupChangeKind_RenamedCopyWithImpl<$Res>
    implements $GroupChangeKind_RenamedCopyWith<$Res> {
  _$GroupChangeKind_RenamedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Renamed _self;
  final $Res Function(GroupChangeKind_Renamed) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(GroupChangeKind_Renamed(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GroupChangeKind_Described extends GroupChangeKind {
  const GroupChangeKind_Described({this.description}): super._();
  

 final  String? description;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_DescribedCopyWith<GroupChangeKind_Described> get copyWith => _$GroupChangeKind_DescribedCopyWithImpl<GroupChangeKind_Described>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Described&&(identical(other.description, description) || other.description == description));
}


@override
int get hashCode => Object.hash(runtimeType,description);

@override
String toString() {
  return 'GroupChangeKind.described(description: $description)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_DescribedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_DescribedCopyWith(GroupChangeKind_Described value, $Res Function(GroupChangeKind_Described) _then) = _$GroupChangeKind_DescribedCopyWithImpl;
@useResult
$Res call({
 String? description
});




}
/// @nodoc
class _$GroupChangeKind_DescribedCopyWithImpl<$Res>
    implements $GroupChangeKind_DescribedCopyWith<$Res> {
  _$GroupChangeKind_DescribedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Described _self;
  final $Res Function(GroupChangeKind_Described) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? description = freezed,}) {
  return _then(GroupChangeKind_Described(
description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class GroupChangeKind_InfoLocked extends GroupChangeKind {
  const GroupChangeKind_InfoLocked({required this.locked}): super._();
  

 final  bool locked;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_InfoLockedCopyWith<GroupChangeKind_InfoLocked> get copyWith => _$GroupChangeKind_InfoLockedCopyWithImpl<GroupChangeKind_InfoLocked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_InfoLocked&&(identical(other.locked, locked) || other.locked == locked));
}


@override
int get hashCode => Object.hash(runtimeType,locked);

@override
String toString() {
  return 'GroupChangeKind.infoLocked(locked: $locked)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_InfoLockedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_InfoLockedCopyWith(GroupChangeKind_InfoLocked value, $Res Function(GroupChangeKind_InfoLocked) _then) = _$GroupChangeKind_InfoLockedCopyWithImpl;
@useResult
$Res call({
 bool locked
});




}
/// @nodoc
class _$GroupChangeKind_InfoLockedCopyWithImpl<$Res>
    implements $GroupChangeKind_InfoLockedCopyWith<$Res> {
  _$GroupChangeKind_InfoLockedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_InfoLocked _self;
  final $Res Function(GroupChangeKind_InfoLocked) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? locked = null,}) {
  return _then(GroupChangeKind_InfoLocked(
locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class GroupChangeKind_AdminsOnly extends GroupChangeKind {
  const GroupChangeKind_AdminsOnly({required this.enabled}): super._();
  

 final  bool enabled;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_AdminsOnlyCopyWith<GroupChangeKind_AdminsOnly> get copyWith => _$GroupChangeKind_AdminsOnlyCopyWithImpl<GroupChangeKind_AdminsOnly>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_AdminsOnly&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'GroupChangeKind.adminsOnly(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_AdminsOnlyCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_AdminsOnlyCopyWith(GroupChangeKind_AdminsOnly value, $Res Function(GroupChangeKind_AdminsOnly) _then) = _$GroupChangeKind_AdminsOnlyCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$GroupChangeKind_AdminsOnlyCopyWithImpl<$Res>
    implements $GroupChangeKind_AdminsOnlyCopyWith<$Res> {
  _$GroupChangeKind_AdminsOnlyCopyWithImpl(this._self, this._then);

  final GroupChangeKind_AdminsOnly _self;
  final $Res Function(GroupChangeKind_AdminsOnly) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(GroupChangeKind_AdminsOnly(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class GroupChangeKind_Disappearing extends GroupChangeKind {
  const GroupChangeKind_Disappearing({required this.seconds}): super._();
  

 final  int seconds;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_DisappearingCopyWith<GroupChangeKind_Disappearing> get copyWith => _$GroupChangeKind_DisappearingCopyWithImpl<GroupChangeKind_Disappearing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Disappearing&&(identical(other.seconds, seconds) || other.seconds == seconds));
}


@override
int get hashCode => Object.hash(runtimeType,seconds);

@override
String toString() {
  return 'GroupChangeKind.disappearing(seconds: $seconds)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_DisappearingCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_DisappearingCopyWith(GroupChangeKind_Disappearing value, $Res Function(GroupChangeKind_Disappearing) _then) = _$GroupChangeKind_DisappearingCopyWithImpl;
@useResult
$Res call({
 int seconds
});




}
/// @nodoc
class _$GroupChangeKind_DisappearingCopyWithImpl<$Res>
    implements $GroupChangeKind_DisappearingCopyWith<$Res> {
  _$GroupChangeKind_DisappearingCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Disappearing _self;
  final $Res Function(GroupChangeKind_Disappearing) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? seconds = null,}) {
  return _then(GroupChangeKind_Disappearing(
seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class GroupChangeKind_ApprovalRequired extends GroupChangeKind {
  const GroupChangeKind_ApprovalRequired({required this.enabled}): super._();
  

 final  bool enabled;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_ApprovalRequiredCopyWith<GroupChangeKind_ApprovalRequired> get copyWith => _$GroupChangeKind_ApprovalRequiredCopyWithImpl<GroupChangeKind_ApprovalRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_ApprovalRequired&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'GroupChangeKind.approvalRequired(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_ApprovalRequiredCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_ApprovalRequiredCopyWith(GroupChangeKind_ApprovalRequired value, $Res Function(GroupChangeKind_ApprovalRequired) _then) = _$GroupChangeKind_ApprovalRequiredCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$GroupChangeKind_ApprovalRequiredCopyWithImpl<$Res>
    implements $GroupChangeKind_ApprovalRequiredCopyWith<$Res> {
  _$GroupChangeKind_ApprovalRequiredCopyWithImpl(this._self, this._then);

  final GroupChangeKind_ApprovalRequired _self;
  final $Res Function(GroupChangeKind_ApprovalRequired) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(GroupChangeKind_ApprovalRequired(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class GroupChangeKind_JoinRequested extends GroupChangeKind {
  const GroupChangeKind_JoinRequested({required final  List<String> members}): _members = members,super._();
  

 final  List<String> _members;
 List<String> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_JoinRequestedCopyWith<GroupChangeKind_JoinRequested> get copyWith => _$GroupChangeKind_JoinRequestedCopyWithImpl<GroupChangeKind_JoinRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_JoinRequested&&const DeepCollectionEquality().equals(other._members, _members));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_members));

@override
String toString() {
  return 'GroupChangeKind.joinRequested(members: $members)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_JoinRequestedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_JoinRequestedCopyWith(GroupChangeKind_JoinRequested value, $Res Function(GroupChangeKind_JoinRequested) _then) = _$GroupChangeKind_JoinRequestedCopyWithImpl;
@useResult
$Res call({
 List<String> members
});




}
/// @nodoc
class _$GroupChangeKind_JoinRequestedCopyWithImpl<$Res>
    implements $GroupChangeKind_JoinRequestedCopyWith<$Res> {
  _$GroupChangeKind_JoinRequestedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_JoinRequested _self;
  final $Res Function(GroupChangeKind_JoinRequested) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? members = null,}) {
  return _then(GroupChangeKind_JoinRequested(
members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class GroupChangeKind_JoinRequestWithdrawn extends GroupChangeKind {
  const GroupChangeKind_JoinRequestWithdrawn({required final  List<String> members}): _members = members,super._();
  

 final  List<String> _members;
 List<String> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}


/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_JoinRequestWithdrawnCopyWith<GroupChangeKind_JoinRequestWithdrawn> get copyWith => _$GroupChangeKind_JoinRequestWithdrawnCopyWithImpl<GroupChangeKind_JoinRequestWithdrawn>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_JoinRequestWithdrawn&&const DeepCollectionEquality().equals(other._members, _members));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_members));

@override
String toString() {
  return 'GroupChangeKind.joinRequestWithdrawn(members: $members)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_JoinRequestWithdrawnCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_JoinRequestWithdrawnCopyWith(GroupChangeKind_JoinRequestWithdrawn value, $Res Function(GroupChangeKind_JoinRequestWithdrawn) _then) = _$GroupChangeKind_JoinRequestWithdrawnCopyWithImpl;
@useResult
$Res call({
 List<String> members
});




}
/// @nodoc
class _$GroupChangeKind_JoinRequestWithdrawnCopyWithImpl<$Res>
    implements $GroupChangeKind_JoinRequestWithdrawnCopyWith<$Res> {
  _$GroupChangeKind_JoinRequestWithdrawnCopyWithImpl(this._self, this._then);

  final GroupChangeKind_JoinRequestWithdrawn _self;
  final $Res Function(GroupChangeKind_JoinRequestWithdrawn) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? members = null,}) {
  return _then(GroupChangeKind_JoinRequestWithdrawn(
members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class GroupChangeKind_AddingRestricted extends GroupChangeKind {
  const GroupChangeKind_AddingRestricted({required this.adminsOnly}): super._();
  

 final  bool adminsOnly;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_AddingRestrictedCopyWith<GroupChangeKind_AddingRestricted> get copyWith => _$GroupChangeKind_AddingRestrictedCopyWithImpl<GroupChangeKind_AddingRestricted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_AddingRestricted&&(identical(other.adminsOnly, adminsOnly) || other.adminsOnly == adminsOnly));
}


@override
int get hashCode => Object.hash(runtimeType,adminsOnly);

@override
String toString() {
  return 'GroupChangeKind.addingRestricted(adminsOnly: $adminsOnly)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_AddingRestrictedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_AddingRestrictedCopyWith(GroupChangeKind_AddingRestricted value, $Res Function(GroupChangeKind_AddingRestricted) _then) = _$GroupChangeKind_AddingRestrictedCopyWithImpl;
@useResult
$Res call({
 bool adminsOnly
});




}
/// @nodoc
class _$GroupChangeKind_AddingRestrictedCopyWithImpl<$Res>
    implements $GroupChangeKind_AddingRestrictedCopyWith<$Res> {
  _$GroupChangeKind_AddingRestrictedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_AddingRestricted _self;
  final $Res Function(GroupChangeKind_AddingRestricted) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? adminsOnly = null,}) {
  return _then(GroupChangeKind_AddingRestricted(
adminsOnly: null == adminsOnly ? _self.adminsOnly : adminsOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class GroupChangeKind_InviteLink extends GroupChangeKind {
  const GroupChangeKind_InviteLink({this.code}): super._();
  

 final  String? code;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_InviteLinkCopyWith<GroupChangeKind_InviteLink> get copyWith => _$GroupChangeKind_InviteLinkCopyWithImpl<GroupChangeKind_InviteLink>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_InviteLink&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,code);

@override
String toString() {
  return 'GroupChangeKind.inviteLink(code: $code)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_InviteLinkCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_InviteLinkCopyWith(GroupChangeKind_InviteLink value, $Res Function(GroupChangeKind_InviteLink) _then) = _$GroupChangeKind_InviteLinkCopyWithImpl;
@useResult
$Res call({
 String? code
});




}
/// @nodoc
class _$GroupChangeKind_InviteLinkCopyWithImpl<$Res>
    implements $GroupChangeKind_InviteLinkCopyWith<$Res> {
  _$GroupChangeKind_InviteLinkCopyWithImpl(this._self, this._then);

  final GroupChangeKind_InviteLink _self;
  final $Res Function(GroupChangeKind_InviteLink) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = freezed,}) {
  return _then(GroupChangeKind_InviteLink(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class GroupChangeKind_Created extends GroupChangeKind {
  const GroupChangeKind_Created(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Created);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupChangeKind.created()';
}


}




/// @nodoc


class GroupChangeKind_Deleted extends GroupChangeKind {
  const GroupChangeKind_Deleted({this.reason}): super._();
  

 final  String? reason;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_DeletedCopyWith<GroupChangeKind_Deleted> get copyWith => _$GroupChangeKind_DeletedCopyWithImpl<GroupChangeKind_Deleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Deleted&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'GroupChangeKind.deleted(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_DeletedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_DeletedCopyWith(GroupChangeKind_Deleted value, $Res Function(GroupChangeKind_Deleted) _then) = _$GroupChangeKind_DeletedCopyWithImpl;
@useResult
$Res call({
 String? reason
});




}
/// @nodoc
class _$GroupChangeKind_DeletedCopyWithImpl<$Res>
    implements $GroupChangeKind_DeletedCopyWith<$Res> {
  _$GroupChangeKind_DeletedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Deleted _self;
  final $Res Function(GroupChangeKind_Deleted) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(GroupChangeKind_Deleted(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class GroupChangeKind_LinksChanged extends GroupChangeKind {
  const GroupChangeKind_LinksChanged(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_LinksChanged);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GroupChangeKind.linksChanged()';
}


}




/// @nodoc


class GroupChangeKind_Suspended extends GroupChangeKind {
  const GroupChangeKind_Suspended({required this.suspended}): super._();
  

 final  bool suspended;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_SuspendedCopyWith<GroupChangeKind_Suspended> get copyWith => _$GroupChangeKind_SuspendedCopyWithImpl<GroupChangeKind_Suspended>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Suspended&&(identical(other.suspended, suspended) || other.suspended == suspended));
}


@override
int get hashCode => Object.hash(runtimeType,suspended);

@override
String toString() {
  return 'GroupChangeKind.suspended(suspended: $suspended)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_SuspendedCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_SuspendedCopyWith(GroupChangeKind_Suspended value, $Res Function(GroupChangeKind_Suspended) _then) = _$GroupChangeKind_SuspendedCopyWithImpl;
@useResult
$Res call({
 bool suspended
});




}
/// @nodoc
class _$GroupChangeKind_SuspendedCopyWithImpl<$Res>
    implements $GroupChangeKind_SuspendedCopyWith<$Res> {
  _$GroupChangeKind_SuspendedCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Suspended _self;
  final $Res Function(GroupChangeKind_Suspended) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? suspended = null,}) {
  return _then(GroupChangeKind_Suspended(
suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class GroupChangeKind_Other extends GroupChangeKind {
  const GroupChangeKind_Other({required this.kind, required this.json}): super._();
  

 final  String kind;
 final  String json;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupChangeKind_OtherCopyWith<GroupChangeKind_Other> get copyWith => _$GroupChangeKind_OtherCopyWithImpl<GroupChangeKind_Other>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupChangeKind_Other&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.json, json) || other.json == json));
}


@override
int get hashCode => Object.hash(runtimeType,kind,json);

@override
String toString() {
  return 'GroupChangeKind.other(kind: $kind, json: $json)';
}


}

/// @nodoc
abstract mixin class $GroupChangeKind_OtherCopyWith<$Res> implements $GroupChangeKindCopyWith<$Res> {
  factory $GroupChangeKind_OtherCopyWith(GroupChangeKind_Other value, $Res Function(GroupChangeKind_Other) _then) = _$GroupChangeKind_OtherCopyWithImpl;
@useResult
$Res call({
 String kind, String json
});




}
/// @nodoc
class _$GroupChangeKind_OtherCopyWithImpl<$Res>
    implements $GroupChangeKind_OtherCopyWith<$Res> {
  _$GroupChangeKind_OtherCopyWithImpl(this._self, this._then);

  final GroupChangeKind_Other _self;
  final $Res Function(GroupChangeKind_Other) _then;

/// Create a copy of GroupChangeKind
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? json = null,}) {
  return _then(GroupChangeKind_Other(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,json: null == json ? _self.json : json // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HistoryChat {

 String get id;/// The chat's other address: a phone number for a private id, and the reverse.
 String? get otherId; String? get name; int get unread; bool get markedUnread; bool get archived; bool get pinned; bool get locked; DateTime? get mutedUntil; DateTime? get lastMessage; int? get disappearsAfter;/// The phone has no older messages of this chat.
 bool get complete;
/// Create a copy of HistoryChat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryChatCopyWith<HistoryChat> get copyWith => _$HistoryChatCopyWithImpl<HistoryChat>(this as HistoryChat, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryChat&&(identical(other.id, id) || other.id == id)&&(identical(other.otherId, otherId) || other.otherId == otherId)&&(identical(other.name, name) || other.name == name)&&(identical(other.unread, unread) || other.unread == unread)&&(identical(other.markedUnread, markedUnread) || other.markedUnread == markedUnread)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.locked, locked) || other.locked == locked)&&(identical(other.mutedUntil, mutedUntil) || other.mutedUntil == mutedUntil)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage)&&(identical(other.disappearsAfter, disappearsAfter) || other.disappearsAfter == disappearsAfter)&&(identical(other.complete, complete) || other.complete == complete));
}


@override
int get hashCode => Object.hash(runtimeType,id,otherId,name,unread,markedUnread,archived,pinned,locked,mutedUntil,lastMessage,disappearsAfter,complete);

@override
String toString() {
  return 'HistoryChat(id: $id, otherId: $otherId, name: $name, unread: $unread, markedUnread: $markedUnread, archived: $archived, pinned: $pinned, locked: $locked, mutedUntil: $mutedUntil, lastMessage: $lastMessage, disappearsAfter: $disappearsAfter, complete: $complete)';
}


}

/// @nodoc
abstract mixin class $HistoryChatCopyWith<$Res>  {
  factory $HistoryChatCopyWith(HistoryChat value, $Res Function(HistoryChat) _then) = _$HistoryChatCopyWithImpl;
@useResult
$Res call({
 String id, String? otherId, String? name, int unread, bool markedUnread, bool archived, bool pinned, bool locked, DateTime? mutedUntil, DateTime? lastMessage, int? disappearsAfter, bool complete
});




}
/// @nodoc
class _$HistoryChatCopyWithImpl<$Res>
    implements $HistoryChatCopyWith<$Res> {
  _$HistoryChatCopyWithImpl(this._self, this._then);

  final HistoryChat _self;
  final $Res Function(HistoryChat) _then;

/// Create a copy of HistoryChat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? otherId = freezed,Object? name = freezed,Object? unread = null,Object? markedUnread = null,Object? archived = null,Object? pinned = null,Object? locked = null,Object? mutedUntil = freezed,Object? lastMessage = freezed,Object? disappearsAfter = freezed,Object? complete = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,otherId: freezed == otherId ? _self.otherId : otherId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,unread: null == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as int,markedUnread: null == markedUnread ? _self.markedUnread : markedUnread // ignore: cast_nullable_to_non_nullable
as bool,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,mutedUntil: freezed == mutedUntil ? _self.mutedUntil : mutedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as DateTime?,disappearsAfter: freezed == disappearsAfter ? _self.disappearsAfter : disappearsAfter // ignore: cast_nullable_to_non_nullable
as int?,complete: null == complete ? _self.complete : complete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryChat].
extension HistoryChatPatterns on HistoryChat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryChat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryChat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryChat value)  $default,){
final _that = this;
switch (_that) {
case _HistoryChat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryChat value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryChat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? otherId,  String? name,  int unread,  bool markedUnread,  bool archived,  bool pinned,  bool locked,  DateTime? mutedUntil,  DateTime? lastMessage,  int? disappearsAfter,  bool complete)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryChat() when $default != null:
return $default(_that.id,_that.otherId,_that.name,_that.unread,_that.markedUnread,_that.archived,_that.pinned,_that.locked,_that.mutedUntil,_that.lastMessage,_that.disappearsAfter,_that.complete);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? otherId,  String? name,  int unread,  bool markedUnread,  bool archived,  bool pinned,  bool locked,  DateTime? mutedUntil,  DateTime? lastMessage,  int? disappearsAfter,  bool complete)  $default,) {final _that = this;
switch (_that) {
case _HistoryChat():
return $default(_that.id,_that.otherId,_that.name,_that.unread,_that.markedUnread,_that.archived,_that.pinned,_that.locked,_that.mutedUntil,_that.lastMessage,_that.disappearsAfter,_that.complete);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? otherId,  String? name,  int unread,  bool markedUnread,  bool archived,  bool pinned,  bool locked,  DateTime? mutedUntil,  DateTime? lastMessage,  int? disappearsAfter,  bool complete)?  $default,) {final _that = this;
switch (_that) {
case _HistoryChat() when $default != null:
return $default(_that.id,_that.otherId,_that.name,_that.unread,_that.markedUnread,_that.archived,_that.pinned,_that.locked,_that.mutedUntil,_that.lastMessage,_that.disappearsAfter,_that.complete);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryChat implements HistoryChat {
  const _HistoryChat({required this.id, this.otherId, this.name, required this.unread, required this.markedUnread, required this.archived, required this.pinned, required this.locked, this.mutedUntil, this.lastMessage, this.disappearsAfter, required this.complete});
  

@override final  String id;
/// The chat's other address: a phone number for a private id, and the reverse.
@override final  String? otherId;
@override final  String? name;
@override final  int unread;
@override final  bool markedUnread;
@override final  bool archived;
@override final  bool pinned;
@override final  bool locked;
@override final  DateTime? mutedUntil;
@override final  DateTime? lastMessage;
@override final  int? disappearsAfter;
/// The phone has no older messages of this chat.
@override final  bool complete;

/// Create a copy of HistoryChat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryChatCopyWith<_HistoryChat> get copyWith => __$HistoryChatCopyWithImpl<_HistoryChat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryChat&&(identical(other.id, id) || other.id == id)&&(identical(other.otherId, otherId) || other.otherId == otherId)&&(identical(other.name, name) || other.name == name)&&(identical(other.unread, unread) || other.unread == unread)&&(identical(other.markedUnread, markedUnread) || other.markedUnread == markedUnread)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.locked, locked) || other.locked == locked)&&(identical(other.mutedUntil, mutedUntil) || other.mutedUntil == mutedUntil)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage)&&(identical(other.disappearsAfter, disappearsAfter) || other.disappearsAfter == disappearsAfter)&&(identical(other.complete, complete) || other.complete == complete));
}


@override
int get hashCode => Object.hash(runtimeType,id,otherId,name,unread,markedUnread,archived,pinned,locked,mutedUntil,lastMessage,disappearsAfter,complete);

@override
String toString() {
  return 'HistoryChat(id: $id, otherId: $otherId, name: $name, unread: $unread, markedUnread: $markedUnread, archived: $archived, pinned: $pinned, locked: $locked, mutedUntil: $mutedUntil, lastMessage: $lastMessage, disappearsAfter: $disappearsAfter, complete: $complete)';
}


}

/// @nodoc
abstract mixin class _$HistoryChatCopyWith<$Res> implements $HistoryChatCopyWith<$Res> {
  factory _$HistoryChatCopyWith(_HistoryChat value, $Res Function(_HistoryChat) _then) = __$HistoryChatCopyWithImpl;
@override @useResult
$Res call({
 String id, String? otherId, String? name, int unread, bool markedUnread, bool archived, bool pinned, bool locked, DateTime? mutedUntil, DateTime? lastMessage, int? disappearsAfter, bool complete
});




}
/// @nodoc
class __$HistoryChatCopyWithImpl<$Res>
    implements _$HistoryChatCopyWith<$Res> {
  __$HistoryChatCopyWithImpl(this._self, this._then);

  final _HistoryChat _self;
  final $Res Function(_HistoryChat) _then;

/// Create a copy of HistoryChat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? otherId = freezed,Object? name = freezed,Object? unread = null,Object? markedUnread = null,Object? archived = null,Object? pinned = null,Object? locked = null,Object? mutedUntil = freezed,Object? lastMessage = freezed,Object? disappearsAfter = freezed,Object? complete = null,}) {
  return _then(_HistoryChat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,otherId: freezed == otherId ? _self.otherId : otherId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,unread: null == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as int,markedUnread: null == markedUnread ? _self.markedUnread : markedUnread // ignore: cast_nullable_to_non_nullable
as bool,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,mutedUntil: freezed == mutedUntil ? _self.mutedUntil : mutedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as DateTime?,disappearsAfter: freezed == disappearsAfter ? _self.disappearsAfter : disappearsAfter // ignore: cast_nullable_to_non_nullable
as int?,complete: null == complete ? _self.complete : complete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$PushName {

 String get id; String get name;
/// Create a copy of PushName
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PushNameCopyWith<PushName> get copyWith => _$PushNameCopyWithImpl<PushName>(this as PushName, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PushName&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'PushName(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $PushNameCopyWith<$Res>  {
  factory $PushNameCopyWith(PushName value, $Res Function(PushName) _then) = _$PushNameCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$PushNameCopyWithImpl<$Res>
    implements $PushNameCopyWith<$Res> {
  _$PushNameCopyWithImpl(this._self, this._then);

  final PushName _self;
  final $Res Function(PushName) _then;

/// Create a copy of PushName
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PushName].
extension PushNamePatterns on PushName {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PushName value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PushName() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PushName value)  $default,){
final _that = this;
switch (_that) {
case _PushName():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PushName value)?  $default,){
final _that = this;
switch (_that) {
case _PushName() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PushName() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _PushName():
return $default(_that.id,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _PushName() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _PushName implements PushName {
  const _PushName({required this.id, required this.name});
  

@override final  String id;
@override final  String name;

/// Create a copy of PushName
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PushNameCopyWith<_PushName> get copyWith => __$PushNameCopyWithImpl<_PushName>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PushName&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'PushName(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$PushNameCopyWith<$Res> implements $PushNameCopyWith<$Res> {
  factory _$PushNameCopyWith(_PushName value, $Res Function(_PushName) _then) = __$PushNameCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$PushNameCopyWithImpl<$Res>
    implements _$PushNameCopyWith<$Res> {
  __$PushNameCopyWithImpl(this._self, this._then);

  final _PushName _self;
  final $Res Function(_PushName) _then;

/// Create a copy of PushName
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_PushName(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ReactionCount {

/// The emoji, or the hash of a poll option.
 String get key; int get count;
/// Create a copy of ReactionCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReactionCountCopyWith<ReactionCount> get copyWith => _$ReactionCountCopyWithImpl<ReactionCount>(this as ReactionCount, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReactionCount&&(identical(other.key, key) || other.key == key)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,key,count);

@override
String toString() {
  return 'ReactionCount(key: $key, count: $count)';
}


}

/// @nodoc
abstract mixin class $ReactionCountCopyWith<$Res>  {
  factory $ReactionCountCopyWith(ReactionCount value, $Res Function(ReactionCount) _then) = _$ReactionCountCopyWithImpl;
@useResult
$Res call({
 String key, int count
});




}
/// @nodoc
class _$ReactionCountCopyWithImpl<$Res>
    implements $ReactionCountCopyWith<$Res> {
  _$ReactionCountCopyWithImpl(this._self, this._then);

  final ReactionCount _self;
  final $Res Function(ReactionCount) _then;

/// Create a copy of ReactionCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? count = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReactionCount].
extension ReactionCountPatterns on ReactionCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReactionCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReactionCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReactionCount value)  $default,){
final _that = this;
switch (_that) {
case _ReactionCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReactionCount value)?  $default,){
final _that = this;
switch (_that) {
case _ReactionCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReactionCount() when $default != null:
return $default(_that.key,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  int count)  $default,) {final _that = this;
switch (_that) {
case _ReactionCount():
return $default(_that.key,_that.count);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  int count)?  $default,) {final _that = this;
switch (_that) {
case _ReactionCount() when $default != null:
return $default(_that.key,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _ReactionCount implements ReactionCount {
  const _ReactionCount({required this.key, required this.count});
  

/// The emoji, or the hash of a poll option.
@override final  String key;
@override final  int count;

/// Create a copy of ReactionCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReactionCountCopyWith<_ReactionCount> get copyWith => __$ReactionCountCopyWithImpl<_ReactionCount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReactionCount&&(identical(other.key, key) || other.key == key)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,key,count);

@override
String toString() {
  return 'ReactionCount(key: $key, count: $count)';
}


}

/// @nodoc
abstract mixin class _$ReactionCountCopyWith<$Res> implements $ReactionCountCopyWith<$Res> {
  factory _$ReactionCountCopyWith(_ReactionCount value, $Res Function(_ReactionCount) _then) = __$ReactionCountCopyWithImpl;
@override @useResult
$Res call({
 String key, int count
});




}
/// @nodoc
class __$ReactionCountCopyWithImpl<$Res>
    implements _$ReactionCountCopyWith<$Res> {
  __$ReactionCountCopyWithImpl(this._self, this._then);

  final _ReactionCount _self;
  final $Res Function(_ReactionCount) _then;

/// Create a copy of ReactionCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? count = null,}) {
  return _then(_ReactionCount(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Receipt {

 String get chat;/// The person who received or read the messages.
 String get by; List<String> get messageIds; ReceiptKind get kind;/// You read it on another of your devices.
 bool get byMe; DateTime get timestamp;
/// Create a copy of Receipt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceiptCopyWith<Receipt> get copyWith => _$ReceiptCopyWithImpl<Receipt>(this as Receipt, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Receipt&&(identical(other.chat, chat) || other.chat == chat)&&(identical(other.by, by) || other.by == by)&&const DeepCollectionEquality().equals(other.messageIds, messageIds)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.byMe, byMe) || other.byMe == byMe)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,chat,by,const DeepCollectionEquality().hash(messageIds),kind,byMe,timestamp);

@override
String toString() {
  return 'Receipt(chat: $chat, by: $by, messageIds: $messageIds, kind: $kind, byMe: $byMe, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $ReceiptCopyWith<$Res>  {
  factory $ReceiptCopyWith(Receipt value, $Res Function(Receipt) _then) = _$ReceiptCopyWithImpl;
@useResult
$Res call({
 String chat, String by, List<String> messageIds, ReceiptKind kind, bool byMe, DateTime timestamp
});




}
/// @nodoc
class _$ReceiptCopyWithImpl<$Res>
    implements $ReceiptCopyWith<$Res> {
  _$ReceiptCopyWithImpl(this._self, this._then);

  final Receipt _self;
  final $Res Function(Receipt) _then;

/// Create a copy of Receipt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? chat = null,Object? by = null,Object? messageIds = null,Object? kind = null,Object? byMe = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as String,by: null == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String,messageIds: null == messageIds ? _self.messageIds : messageIds // ignore: cast_nullable_to_non_nullable
as List<String>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ReceiptKind,byMe: null == byMe ? _self.byMe : byMe // ignore: cast_nullable_to_non_nullable
as bool,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Receipt].
extension ReceiptPatterns on Receipt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Receipt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Receipt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Receipt value)  $default,){
final _that = this;
switch (_that) {
case _Receipt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Receipt value)?  $default,){
final _that = this;
switch (_that) {
case _Receipt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String chat,  String by,  List<String> messageIds,  ReceiptKind kind,  bool byMe,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Receipt() when $default != null:
return $default(_that.chat,_that.by,_that.messageIds,_that.kind,_that.byMe,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String chat,  String by,  List<String> messageIds,  ReceiptKind kind,  bool byMe,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _Receipt():
return $default(_that.chat,_that.by,_that.messageIds,_that.kind,_that.byMe,_that.timestamp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String chat,  String by,  List<String> messageIds,  ReceiptKind kind,  bool byMe,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _Receipt() when $default != null:
return $default(_that.chat,_that.by,_that.messageIds,_that.kind,_that.byMe,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _Receipt implements Receipt {
  const _Receipt({required this.chat, required this.by, required final  List<String> messageIds, required this.kind, required this.byMe, required this.timestamp}): _messageIds = messageIds;
  

@override final  String chat;
/// The person who received or read the messages.
@override final  String by;
 final  List<String> _messageIds;
@override List<String> get messageIds {
  if (_messageIds is EqualUnmodifiableListView) return _messageIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messageIds);
}

@override final  ReceiptKind kind;
/// You read it on another of your devices.
@override final  bool byMe;
@override final  DateTime timestamp;

/// Create a copy of Receipt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceiptCopyWith<_Receipt> get copyWith => __$ReceiptCopyWithImpl<_Receipt>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Receipt&&(identical(other.chat, chat) || other.chat == chat)&&(identical(other.by, by) || other.by == by)&&const DeepCollectionEquality().equals(other._messageIds, _messageIds)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.byMe, byMe) || other.byMe == byMe)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,chat,by,const DeepCollectionEquality().hash(_messageIds),kind,byMe,timestamp);

@override
String toString() {
  return 'Receipt(chat: $chat, by: $by, messageIds: $messageIds, kind: $kind, byMe: $byMe, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$ReceiptCopyWith<$Res> implements $ReceiptCopyWith<$Res> {
  factory _$ReceiptCopyWith(_Receipt value, $Res Function(_Receipt) _then) = __$ReceiptCopyWithImpl;
@override @useResult
$Res call({
 String chat, String by, List<String> messageIds, ReceiptKind kind, bool byMe, DateTime timestamp
});




}
/// @nodoc
class __$ReceiptCopyWithImpl<$Res>
    implements _$ReceiptCopyWith<$Res> {
  __$ReceiptCopyWithImpl(this._self, this._then);

  final _Receipt _self;
  final $Res Function(_Receipt) _then;

/// Create a copy of Receipt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? chat = null,Object? by = null,Object? messageIds = null,Object? kind = null,Object? byMe = null,Object? timestamp = null,}) {
  return _then(_Receipt(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as String,by: null == by ? _self.by : by // ignore: cast_nullable_to_non_nullable
as String,messageIds: null == messageIds ? _self._messageIds : messageIds // ignore: cast_nullable_to_non_nullable
as List<String>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ReceiptKind,byMe: null == byMe ? _self.byMe : byMe // ignore: cast_nullable_to_non_nullable
as bool,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$WaEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WaEvent()';
}


}

/// @nodoc
class $WaEventCopyWith<$Res>  {
$WaEventCopyWith(WaEvent _, $Res Function(WaEvent) __);
}


/// Adds pattern-matching-related methods to [WaEvent].
extension WaEventPatterns on WaEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WaEvent_QrCode value)?  qrCode,TResult Function( WaEvent_PairingCode value)?  pairingCode,TResult Function( WaEvent_PairingFailed value)?  pairingFailed,TResult Function( WaEvent_Paired value)?  paired,TResult Function( WaEvent_Connected value)?  connected,TResult Function( WaEvent_CaughtUp value)?  caughtUp,TResult Function( WaEvent_Disconnected value)?  disconnected,TResult Function( WaEvent_LoggedOut value)?  loggedOut,TResult Function( WaEvent_Banned value)?  banned,TResult Function( WaEvent_ClientOutdated value)?  clientOutdated,TResult Function( WaEvent_Replaced value)?  replaced,TResult Function( WaEvent_Stopped value)?  stopped,TResult Function( WaEvent_Message value)?  message,TResult Function( WaEvent_MessageUnreadable value)?  messageUnreadable,TResult Function( WaEvent_Receipt value)?  receipt,TResult Function( WaEvent_MessageAccepted value)?  messageAccepted,TResult Function( WaEvent_History value)?  history,TResult Function( WaEvent_MessageStarred value)?  messageStarred,TResult Function( WaEvent_MessageDeletedForMe value)?  messageDeletedForMe,TResult Function( WaEvent_Typing value)?  typing,TResult Function( WaEvent_PresenceChanged value)?  presenceChanged,TResult Function( WaEvent_PictureChanged value)?  pictureChanged,TResult Function( WaEvent_AboutChanged value)?  aboutChanged,TResult Function( WaEvent_ContactChanged value)?  contactChanged,TResult Function( WaEvent_NumberChanged value)?  numberChanged,TResult Function( WaEvent_DefaultDisappearingChanged value)?  defaultDisappearingChanged,TResult Function( WaEvent_OwnNameChanged value)?  ownNameChanged,TResult Function( WaEvent_DevicesChanged value)?  devicesChanged,TResult Function( WaEvent_SecurityCodeChanged value)?  securityCodeChanged,TResult Function( WaEvent_GroupChanged value)?  groupChanged,TResult Function( WaEvent_ChatChanged value)?  chatChanged,TResult Function( WaEvent_LabelChanged value)?  labelChanged,TResult Function( WaEvent_LabelAssigned value)?  labelAssigned,TResult Function( WaEvent_QuickReplyChanged value)?  quickReplyChanged,TResult Function( WaEvent_ChannelUpdated value)?  channelUpdated,TResult Function( WaEvent_CallChanged value)?  callChanged,TResult Function( WaEvent_Other value)?  other,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WaEvent_QrCode() when qrCode != null:
return qrCode(_that);case WaEvent_PairingCode() when pairingCode != null:
return pairingCode(_that);case WaEvent_PairingFailed() when pairingFailed != null:
return pairingFailed(_that);case WaEvent_Paired() when paired != null:
return paired(_that);case WaEvent_Connected() when connected != null:
return connected(_that);case WaEvent_CaughtUp() when caughtUp != null:
return caughtUp(_that);case WaEvent_Disconnected() when disconnected != null:
return disconnected(_that);case WaEvent_LoggedOut() when loggedOut != null:
return loggedOut(_that);case WaEvent_Banned() when banned != null:
return banned(_that);case WaEvent_ClientOutdated() when clientOutdated != null:
return clientOutdated(_that);case WaEvent_Replaced() when replaced != null:
return replaced(_that);case WaEvent_Stopped() when stopped != null:
return stopped(_that);case WaEvent_Message() when message != null:
return message(_that);case WaEvent_MessageUnreadable() when messageUnreadable != null:
return messageUnreadable(_that);case WaEvent_Receipt() when receipt != null:
return receipt(_that);case WaEvent_MessageAccepted() when messageAccepted != null:
return messageAccepted(_that);case WaEvent_History() when history != null:
return history(_that);case WaEvent_MessageStarred() when messageStarred != null:
return messageStarred(_that);case WaEvent_MessageDeletedForMe() when messageDeletedForMe != null:
return messageDeletedForMe(_that);case WaEvent_Typing() when typing != null:
return typing(_that);case WaEvent_PresenceChanged() when presenceChanged != null:
return presenceChanged(_that);case WaEvent_PictureChanged() when pictureChanged != null:
return pictureChanged(_that);case WaEvent_AboutChanged() when aboutChanged != null:
return aboutChanged(_that);case WaEvent_ContactChanged() when contactChanged != null:
return contactChanged(_that);case WaEvent_NumberChanged() when numberChanged != null:
return numberChanged(_that);case WaEvent_DefaultDisappearingChanged() when defaultDisappearingChanged != null:
return defaultDisappearingChanged(_that);case WaEvent_OwnNameChanged() when ownNameChanged != null:
return ownNameChanged(_that);case WaEvent_DevicesChanged() when devicesChanged != null:
return devicesChanged(_that);case WaEvent_SecurityCodeChanged() when securityCodeChanged != null:
return securityCodeChanged(_that);case WaEvent_GroupChanged() when groupChanged != null:
return groupChanged(_that);case WaEvent_ChatChanged() when chatChanged != null:
return chatChanged(_that);case WaEvent_LabelChanged() when labelChanged != null:
return labelChanged(_that);case WaEvent_LabelAssigned() when labelAssigned != null:
return labelAssigned(_that);case WaEvent_QuickReplyChanged() when quickReplyChanged != null:
return quickReplyChanged(_that);case WaEvent_ChannelUpdated() when channelUpdated != null:
return channelUpdated(_that);case WaEvent_CallChanged() when callChanged != null:
return callChanged(_that);case WaEvent_Other() when other != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WaEvent_QrCode value)  qrCode,required TResult Function( WaEvent_PairingCode value)  pairingCode,required TResult Function( WaEvent_PairingFailed value)  pairingFailed,required TResult Function( WaEvent_Paired value)  paired,required TResult Function( WaEvent_Connected value)  connected,required TResult Function( WaEvent_CaughtUp value)  caughtUp,required TResult Function( WaEvent_Disconnected value)  disconnected,required TResult Function( WaEvent_LoggedOut value)  loggedOut,required TResult Function( WaEvent_Banned value)  banned,required TResult Function( WaEvent_ClientOutdated value)  clientOutdated,required TResult Function( WaEvent_Replaced value)  replaced,required TResult Function( WaEvent_Stopped value)  stopped,required TResult Function( WaEvent_Message value)  message,required TResult Function( WaEvent_MessageUnreadable value)  messageUnreadable,required TResult Function( WaEvent_Receipt value)  receipt,required TResult Function( WaEvent_MessageAccepted value)  messageAccepted,required TResult Function( WaEvent_History value)  history,required TResult Function( WaEvent_MessageStarred value)  messageStarred,required TResult Function( WaEvent_MessageDeletedForMe value)  messageDeletedForMe,required TResult Function( WaEvent_Typing value)  typing,required TResult Function( WaEvent_PresenceChanged value)  presenceChanged,required TResult Function( WaEvent_PictureChanged value)  pictureChanged,required TResult Function( WaEvent_AboutChanged value)  aboutChanged,required TResult Function( WaEvent_ContactChanged value)  contactChanged,required TResult Function( WaEvent_NumberChanged value)  numberChanged,required TResult Function( WaEvent_DefaultDisappearingChanged value)  defaultDisappearingChanged,required TResult Function( WaEvent_OwnNameChanged value)  ownNameChanged,required TResult Function( WaEvent_DevicesChanged value)  devicesChanged,required TResult Function( WaEvent_SecurityCodeChanged value)  securityCodeChanged,required TResult Function( WaEvent_GroupChanged value)  groupChanged,required TResult Function( WaEvent_ChatChanged value)  chatChanged,required TResult Function( WaEvent_LabelChanged value)  labelChanged,required TResult Function( WaEvent_LabelAssigned value)  labelAssigned,required TResult Function( WaEvent_QuickReplyChanged value)  quickReplyChanged,required TResult Function( WaEvent_ChannelUpdated value)  channelUpdated,required TResult Function( WaEvent_CallChanged value)  callChanged,required TResult Function( WaEvent_Other value)  other,}){
final _that = this;
switch (_that) {
case WaEvent_QrCode():
return qrCode(_that);case WaEvent_PairingCode():
return pairingCode(_that);case WaEvent_PairingFailed():
return pairingFailed(_that);case WaEvent_Paired():
return paired(_that);case WaEvent_Connected():
return connected(_that);case WaEvent_CaughtUp():
return caughtUp(_that);case WaEvent_Disconnected():
return disconnected(_that);case WaEvent_LoggedOut():
return loggedOut(_that);case WaEvent_Banned():
return banned(_that);case WaEvent_ClientOutdated():
return clientOutdated(_that);case WaEvent_Replaced():
return replaced(_that);case WaEvent_Stopped():
return stopped(_that);case WaEvent_Message():
return message(_that);case WaEvent_MessageUnreadable():
return messageUnreadable(_that);case WaEvent_Receipt():
return receipt(_that);case WaEvent_MessageAccepted():
return messageAccepted(_that);case WaEvent_History():
return history(_that);case WaEvent_MessageStarred():
return messageStarred(_that);case WaEvent_MessageDeletedForMe():
return messageDeletedForMe(_that);case WaEvent_Typing():
return typing(_that);case WaEvent_PresenceChanged():
return presenceChanged(_that);case WaEvent_PictureChanged():
return pictureChanged(_that);case WaEvent_AboutChanged():
return aboutChanged(_that);case WaEvent_ContactChanged():
return contactChanged(_that);case WaEvent_NumberChanged():
return numberChanged(_that);case WaEvent_DefaultDisappearingChanged():
return defaultDisappearingChanged(_that);case WaEvent_OwnNameChanged():
return ownNameChanged(_that);case WaEvent_DevicesChanged():
return devicesChanged(_that);case WaEvent_SecurityCodeChanged():
return securityCodeChanged(_that);case WaEvent_GroupChanged():
return groupChanged(_that);case WaEvent_ChatChanged():
return chatChanged(_that);case WaEvent_LabelChanged():
return labelChanged(_that);case WaEvent_LabelAssigned():
return labelAssigned(_that);case WaEvent_QuickReplyChanged():
return quickReplyChanged(_that);case WaEvent_ChannelUpdated():
return channelUpdated(_that);case WaEvent_CallChanged():
return callChanged(_that);case WaEvent_Other():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WaEvent_QrCode value)?  qrCode,TResult? Function( WaEvent_PairingCode value)?  pairingCode,TResult? Function( WaEvent_PairingFailed value)?  pairingFailed,TResult? Function( WaEvent_Paired value)?  paired,TResult? Function( WaEvent_Connected value)?  connected,TResult? Function( WaEvent_CaughtUp value)?  caughtUp,TResult? Function( WaEvent_Disconnected value)?  disconnected,TResult? Function( WaEvent_LoggedOut value)?  loggedOut,TResult? Function( WaEvent_Banned value)?  banned,TResult? Function( WaEvent_ClientOutdated value)?  clientOutdated,TResult? Function( WaEvent_Replaced value)?  replaced,TResult? Function( WaEvent_Stopped value)?  stopped,TResult? Function( WaEvent_Message value)?  message,TResult? Function( WaEvent_MessageUnreadable value)?  messageUnreadable,TResult? Function( WaEvent_Receipt value)?  receipt,TResult? Function( WaEvent_MessageAccepted value)?  messageAccepted,TResult? Function( WaEvent_History value)?  history,TResult? Function( WaEvent_MessageStarred value)?  messageStarred,TResult? Function( WaEvent_MessageDeletedForMe value)?  messageDeletedForMe,TResult? Function( WaEvent_Typing value)?  typing,TResult? Function( WaEvent_PresenceChanged value)?  presenceChanged,TResult? Function( WaEvent_PictureChanged value)?  pictureChanged,TResult? Function( WaEvent_AboutChanged value)?  aboutChanged,TResult? Function( WaEvent_ContactChanged value)?  contactChanged,TResult? Function( WaEvent_NumberChanged value)?  numberChanged,TResult? Function( WaEvent_DefaultDisappearingChanged value)?  defaultDisappearingChanged,TResult? Function( WaEvent_OwnNameChanged value)?  ownNameChanged,TResult? Function( WaEvent_DevicesChanged value)?  devicesChanged,TResult? Function( WaEvent_SecurityCodeChanged value)?  securityCodeChanged,TResult? Function( WaEvent_GroupChanged value)?  groupChanged,TResult? Function( WaEvent_ChatChanged value)?  chatChanged,TResult? Function( WaEvent_LabelChanged value)?  labelChanged,TResult? Function( WaEvent_LabelAssigned value)?  labelAssigned,TResult? Function( WaEvent_QuickReplyChanged value)?  quickReplyChanged,TResult? Function( WaEvent_ChannelUpdated value)?  channelUpdated,TResult? Function( WaEvent_CallChanged value)?  callChanged,TResult? Function( WaEvent_Other value)?  other,}){
final _that = this;
switch (_that) {
case WaEvent_QrCode() when qrCode != null:
return qrCode(_that);case WaEvent_PairingCode() when pairingCode != null:
return pairingCode(_that);case WaEvent_PairingFailed() when pairingFailed != null:
return pairingFailed(_that);case WaEvent_Paired() when paired != null:
return paired(_that);case WaEvent_Connected() when connected != null:
return connected(_that);case WaEvent_CaughtUp() when caughtUp != null:
return caughtUp(_that);case WaEvent_Disconnected() when disconnected != null:
return disconnected(_that);case WaEvent_LoggedOut() when loggedOut != null:
return loggedOut(_that);case WaEvent_Banned() when banned != null:
return banned(_that);case WaEvent_ClientOutdated() when clientOutdated != null:
return clientOutdated(_that);case WaEvent_Replaced() when replaced != null:
return replaced(_that);case WaEvent_Stopped() when stopped != null:
return stopped(_that);case WaEvent_Message() when message != null:
return message(_that);case WaEvent_MessageUnreadable() when messageUnreadable != null:
return messageUnreadable(_that);case WaEvent_Receipt() when receipt != null:
return receipt(_that);case WaEvent_MessageAccepted() when messageAccepted != null:
return messageAccepted(_that);case WaEvent_History() when history != null:
return history(_that);case WaEvent_MessageStarred() when messageStarred != null:
return messageStarred(_that);case WaEvent_MessageDeletedForMe() when messageDeletedForMe != null:
return messageDeletedForMe(_that);case WaEvent_Typing() when typing != null:
return typing(_that);case WaEvent_PresenceChanged() when presenceChanged != null:
return presenceChanged(_that);case WaEvent_PictureChanged() when pictureChanged != null:
return pictureChanged(_that);case WaEvent_AboutChanged() when aboutChanged != null:
return aboutChanged(_that);case WaEvent_ContactChanged() when contactChanged != null:
return contactChanged(_that);case WaEvent_NumberChanged() when numberChanged != null:
return numberChanged(_that);case WaEvent_DefaultDisappearingChanged() when defaultDisappearingChanged != null:
return defaultDisappearingChanged(_that);case WaEvent_OwnNameChanged() when ownNameChanged != null:
return ownNameChanged(_that);case WaEvent_DevicesChanged() when devicesChanged != null:
return devicesChanged(_that);case WaEvent_SecurityCodeChanged() when securityCodeChanged != null:
return securityCodeChanged(_that);case WaEvent_GroupChanged() when groupChanged != null:
return groupChanged(_that);case WaEvent_ChatChanged() when chatChanged != null:
return chatChanged(_that);case WaEvent_LabelChanged() when labelChanged != null:
return labelChanged(_that);case WaEvent_LabelAssigned() when labelAssigned != null:
return labelAssigned(_that);case WaEvent_QuickReplyChanged() when quickReplyChanged != null:
return quickReplyChanged(_that);case WaEvent_ChannelUpdated() when channelUpdated != null:
return channelUpdated(_that);case WaEvent_CallChanged() when callChanged != null:
return callChanged(_that);case WaEvent_Other() when other != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String code,  int validSeconds)?  qrCode,TResult Function( String code,  int validSeconds)?  pairingCode,TResult Function( String reason)?  pairingFailed,TResult Function( String id,  String lid,  String platform)?  paired,TResult Function()?  connected,TResult Function( int count)?  caughtUp,TResult Function( String reason)?  disconnected,TResult Function( String reason,  String? message)?  loggedOut,TResult Function( String reason,  int seconds)?  banned,TResult Function()?  clientOutdated,TResult Function()?  replaced,TResult Function( String reason)?  stopped,TResult Function( Message message)?  message,TResult Function( MessageKey key,  DateTime timestamp,  String? pushName,  UnreadableReason why)?  messageUnreadable,TResult Function( Receipt receipt)?  receipt,TResult Function( String chat,  String id,  String? error)?  messageAccepted,TResult Function( History history)?  history,TResult Function( MessageKey key,  bool starred)?  messageStarred,TResult Function( MessageKey key)?  messageDeletedForMe,TResult Function( String chat,  String sender,  TypingState state)?  typing,TResult Function( String id,  bool online,  DateTime? lastSeen)?  presenceChanged,TResult Function( String id,  String? author,  bool removed)?  pictureChanged,TResult Function( String id,  String about)?  aboutChanged,TResult Function( String id,  String? name,  String? firstName,  bool removed)?  contactChanged,TResult Function( String oldId,  String newId)?  numberChanged,TResult Function( String id,  int seconds)?  defaultDisappearingChanged,TResult Function( String name)?  ownNameChanged,TResult Function( String id)?  devicesChanged,TResult Function( String id)?  securityCodeChanged,TResult Function( GroupChange group)?  groupChanged,TResult Function( String chat,  ChatChange change)?  chatChanged,TResult Function( String id,  String? name,  int? color,  bool deleted)?  labelChanged,TResult Function( String label,  String chat,  String? messageId,  bool assigned)?  labelAssigned,TResult Function( String id,  String? shortcut,  String? text,  bool deleted)?  quickReplyChanged,TResult Function( String channel,  List<ChannelMessageCounts> messages)?  channelUpdated,TResult Function( CallChange call)?  callChanged,TResult Function( String kind,  String json)?  other,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WaEvent_QrCode() when qrCode != null:
return qrCode(_that.code,_that.validSeconds);case WaEvent_PairingCode() when pairingCode != null:
return pairingCode(_that.code,_that.validSeconds);case WaEvent_PairingFailed() when pairingFailed != null:
return pairingFailed(_that.reason);case WaEvent_Paired() when paired != null:
return paired(_that.id,_that.lid,_that.platform);case WaEvent_Connected() when connected != null:
return connected();case WaEvent_CaughtUp() when caughtUp != null:
return caughtUp(_that.count);case WaEvent_Disconnected() when disconnected != null:
return disconnected(_that.reason);case WaEvent_LoggedOut() when loggedOut != null:
return loggedOut(_that.reason,_that.message);case WaEvent_Banned() when banned != null:
return banned(_that.reason,_that.seconds);case WaEvent_ClientOutdated() when clientOutdated != null:
return clientOutdated();case WaEvent_Replaced() when replaced != null:
return replaced();case WaEvent_Stopped() when stopped != null:
return stopped(_that.reason);case WaEvent_Message() when message != null:
return message(_that.message);case WaEvent_MessageUnreadable() when messageUnreadable != null:
return messageUnreadable(_that.key,_that.timestamp,_that.pushName,_that.why);case WaEvent_Receipt() when receipt != null:
return receipt(_that.receipt);case WaEvent_MessageAccepted() when messageAccepted != null:
return messageAccepted(_that.chat,_that.id,_that.error);case WaEvent_History() when history != null:
return history(_that.history);case WaEvent_MessageStarred() when messageStarred != null:
return messageStarred(_that.key,_that.starred);case WaEvent_MessageDeletedForMe() when messageDeletedForMe != null:
return messageDeletedForMe(_that.key);case WaEvent_Typing() when typing != null:
return typing(_that.chat,_that.sender,_that.state);case WaEvent_PresenceChanged() when presenceChanged != null:
return presenceChanged(_that.id,_that.online,_that.lastSeen);case WaEvent_PictureChanged() when pictureChanged != null:
return pictureChanged(_that.id,_that.author,_that.removed);case WaEvent_AboutChanged() when aboutChanged != null:
return aboutChanged(_that.id,_that.about);case WaEvent_ContactChanged() when contactChanged != null:
return contactChanged(_that.id,_that.name,_that.firstName,_that.removed);case WaEvent_NumberChanged() when numberChanged != null:
return numberChanged(_that.oldId,_that.newId);case WaEvent_DefaultDisappearingChanged() when defaultDisappearingChanged != null:
return defaultDisappearingChanged(_that.id,_that.seconds);case WaEvent_OwnNameChanged() when ownNameChanged != null:
return ownNameChanged(_that.name);case WaEvent_DevicesChanged() when devicesChanged != null:
return devicesChanged(_that.id);case WaEvent_SecurityCodeChanged() when securityCodeChanged != null:
return securityCodeChanged(_that.id);case WaEvent_GroupChanged() when groupChanged != null:
return groupChanged(_that.group);case WaEvent_ChatChanged() when chatChanged != null:
return chatChanged(_that.chat,_that.change);case WaEvent_LabelChanged() when labelChanged != null:
return labelChanged(_that.id,_that.name,_that.color,_that.deleted);case WaEvent_LabelAssigned() when labelAssigned != null:
return labelAssigned(_that.label,_that.chat,_that.messageId,_that.assigned);case WaEvent_QuickReplyChanged() when quickReplyChanged != null:
return quickReplyChanged(_that.id,_that.shortcut,_that.text,_that.deleted);case WaEvent_ChannelUpdated() when channelUpdated != null:
return channelUpdated(_that.channel,_that.messages);case WaEvent_CallChanged() when callChanged != null:
return callChanged(_that.call);case WaEvent_Other() when other != null:
return other(_that.kind,_that.json);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String code,  int validSeconds)  qrCode,required TResult Function( String code,  int validSeconds)  pairingCode,required TResult Function( String reason)  pairingFailed,required TResult Function( String id,  String lid,  String platform)  paired,required TResult Function()  connected,required TResult Function( int count)  caughtUp,required TResult Function( String reason)  disconnected,required TResult Function( String reason,  String? message)  loggedOut,required TResult Function( String reason,  int seconds)  banned,required TResult Function()  clientOutdated,required TResult Function()  replaced,required TResult Function( String reason)  stopped,required TResult Function( Message message)  message,required TResult Function( MessageKey key,  DateTime timestamp,  String? pushName,  UnreadableReason why)  messageUnreadable,required TResult Function( Receipt receipt)  receipt,required TResult Function( String chat,  String id,  String? error)  messageAccepted,required TResult Function( History history)  history,required TResult Function( MessageKey key,  bool starred)  messageStarred,required TResult Function( MessageKey key)  messageDeletedForMe,required TResult Function( String chat,  String sender,  TypingState state)  typing,required TResult Function( String id,  bool online,  DateTime? lastSeen)  presenceChanged,required TResult Function( String id,  String? author,  bool removed)  pictureChanged,required TResult Function( String id,  String about)  aboutChanged,required TResult Function( String id,  String? name,  String? firstName,  bool removed)  contactChanged,required TResult Function( String oldId,  String newId)  numberChanged,required TResult Function( String id,  int seconds)  defaultDisappearingChanged,required TResult Function( String name)  ownNameChanged,required TResult Function( String id)  devicesChanged,required TResult Function( String id)  securityCodeChanged,required TResult Function( GroupChange group)  groupChanged,required TResult Function( String chat,  ChatChange change)  chatChanged,required TResult Function( String id,  String? name,  int? color,  bool deleted)  labelChanged,required TResult Function( String label,  String chat,  String? messageId,  bool assigned)  labelAssigned,required TResult Function( String id,  String? shortcut,  String? text,  bool deleted)  quickReplyChanged,required TResult Function( String channel,  List<ChannelMessageCounts> messages)  channelUpdated,required TResult Function( CallChange call)  callChanged,required TResult Function( String kind,  String json)  other,}) {final _that = this;
switch (_that) {
case WaEvent_QrCode():
return qrCode(_that.code,_that.validSeconds);case WaEvent_PairingCode():
return pairingCode(_that.code,_that.validSeconds);case WaEvent_PairingFailed():
return pairingFailed(_that.reason);case WaEvent_Paired():
return paired(_that.id,_that.lid,_that.platform);case WaEvent_Connected():
return connected();case WaEvent_CaughtUp():
return caughtUp(_that.count);case WaEvent_Disconnected():
return disconnected(_that.reason);case WaEvent_LoggedOut():
return loggedOut(_that.reason,_that.message);case WaEvent_Banned():
return banned(_that.reason,_that.seconds);case WaEvent_ClientOutdated():
return clientOutdated();case WaEvent_Replaced():
return replaced();case WaEvent_Stopped():
return stopped(_that.reason);case WaEvent_Message():
return message(_that.message);case WaEvent_MessageUnreadable():
return messageUnreadable(_that.key,_that.timestamp,_that.pushName,_that.why);case WaEvent_Receipt():
return receipt(_that.receipt);case WaEvent_MessageAccepted():
return messageAccepted(_that.chat,_that.id,_that.error);case WaEvent_History():
return history(_that.history);case WaEvent_MessageStarred():
return messageStarred(_that.key,_that.starred);case WaEvent_MessageDeletedForMe():
return messageDeletedForMe(_that.key);case WaEvent_Typing():
return typing(_that.chat,_that.sender,_that.state);case WaEvent_PresenceChanged():
return presenceChanged(_that.id,_that.online,_that.lastSeen);case WaEvent_PictureChanged():
return pictureChanged(_that.id,_that.author,_that.removed);case WaEvent_AboutChanged():
return aboutChanged(_that.id,_that.about);case WaEvent_ContactChanged():
return contactChanged(_that.id,_that.name,_that.firstName,_that.removed);case WaEvent_NumberChanged():
return numberChanged(_that.oldId,_that.newId);case WaEvent_DefaultDisappearingChanged():
return defaultDisappearingChanged(_that.id,_that.seconds);case WaEvent_OwnNameChanged():
return ownNameChanged(_that.name);case WaEvent_DevicesChanged():
return devicesChanged(_that.id);case WaEvent_SecurityCodeChanged():
return securityCodeChanged(_that.id);case WaEvent_GroupChanged():
return groupChanged(_that.group);case WaEvent_ChatChanged():
return chatChanged(_that.chat,_that.change);case WaEvent_LabelChanged():
return labelChanged(_that.id,_that.name,_that.color,_that.deleted);case WaEvent_LabelAssigned():
return labelAssigned(_that.label,_that.chat,_that.messageId,_that.assigned);case WaEvent_QuickReplyChanged():
return quickReplyChanged(_that.id,_that.shortcut,_that.text,_that.deleted);case WaEvent_ChannelUpdated():
return channelUpdated(_that.channel,_that.messages);case WaEvent_CallChanged():
return callChanged(_that.call);case WaEvent_Other():
return other(_that.kind,_that.json);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String code,  int validSeconds)?  qrCode,TResult? Function( String code,  int validSeconds)?  pairingCode,TResult? Function( String reason)?  pairingFailed,TResult? Function( String id,  String lid,  String platform)?  paired,TResult? Function()?  connected,TResult? Function( int count)?  caughtUp,TResult? Function( String reason)?  disconnected,TResult? Function( String reason,  String? message)?  loggedOut,TResult? Function( String reason,  int seconds)?  banned,TResult? Function()?  clientOutdated,TResult? Function()?  replaced,TResult? Function( String reason)?  stopped,TResult? Function( Message message)?  message,TResult? Function( MessageKey key,  DateTime timestamp,  String? pushName,  UnreadableReason why)?  messageUnreadable,TResult? Function( Receipt receipt)?  receipt,TResult? Function( String chat,  String id,  String? error)?  messageAccepted,TResult? Function( History history)?  history,TResult? Function( MessageKey key,  bool starred)?  messageStarred,TResult? Function( MessageKey key)?  messageDeletedForMe,TResult? Function( String chat,  String sender,  TypingState state)?  typing,TResult? Function( String id,  bool online,  DateTime? lastSeen)?  presenceChanged,TResult? Function( String id,  String? author,  bool removed)?  pictureChanged,TResult? Function( String id,  String about)?  aboutChanged,TResult? Function( String id,  String? name,  String? firstName,  bool removed)?  contactChanged,TResult? Function( String oldId,  String newId)?  numberChanged,TResult? Function( String id,  int seconds)?  defaultDisappearingChanged,TResult? Function( String name)?  ownNameChanged,TResult? Function( String id)?  devicesChanged,TResult? Function( String id)?  securityCodeChanged,TResult? Function( GroupChange group)?  groupChanged,TResult? Function( String chat,  ChatChange change)?  chatChanged,TResult? Function( String id,  String? name,  int? color,  bool deleted)?  labelChanged,TResult? Function( String label,  String chat,  String? messageId,  bool assigned)?  labelAssigned,TResult? Function( String id,  String? shortcut,  String? text,  bool deleted)?  quickReplyChanged,TResult? Function( String channel,  List<ChannelMessageCounts> messages)?  channelUpdated,TResult? Function( CallChange call)?  callChanged,TResult? Function( String kind,  String json)?  other,}) {final _that = this;
switch (_that) {
case WaEvent_QrCode() when qrCode != null:
return qrCode(_that.code,_that.validSeconds);case WaEvent_PairingCode() when pairingCode != null:
return pairingCode(_that.code,_that.validSeconds);case WaEvent_PairingFailed() when pairingFailed != null:
return pairingFailed(_that.reason);case WaEvent_Paired() when paired != null:
return paired(_that.id,_that.lid,_that.platform);case WaEvent_Connected() when connected != null:
return connected();case WaEvent_CaughtUp() when caughtUp != null:
return caughtUp(_that.count);case WaEvent_Disconnected() when disconnected != null:
return disconnected(_that.reason);case WaEvent_LoggedOut() when loggedOut != null:
return loggedOut(_that.reason,_that.message);case WaEvent_Banned() when banned != null:
return banned(_that.reason,_that.seconds);case WaEvent_ClientOutdated() when clientOutdated != null:
return clientOutdated();case WaEvent_Replaced() when replaced != null:
return replaced();case WaEvent_Stopped() when stopped != null:
return stopped(_that.reason);case WaEvent_Message() when message != null:
return message(_that.message);case WaEvent_MessageUnreadable() when messageUnreadable != null:
return messageUnreadable(_that.key,_that.timestamp,_that.pushName,_that.why);case WaEvent_Receipt() when receipt != null:
return receipt(_that.receipt);case WaEvent_MessageAccepted() when messageAccepted != null:
return messageAccepted(_that.chat,_that.id,_that.error);case WaEvent_History() when history != null:
return history(_that.history);case WaEvent_MessageStarred() when messageStarred != null:
return messageStarred(_that.key,_that.starred);case WaEvent_MessageDeletedForMe() when messageDeletedForMe != null:
return messageDeletedForMe(_that.key);case WaEvent_Typing() when typing != null:
return typing(_that.chat,_that.sender,_that.state);case WaEvent_PresenceChanged() when presenceChanged != null:
return presenceChanged(_that.id,_that.online,_that.lastSeen);case WaEvent_PictureChanged() when pictureChanged != null:
return pictureChanged(_that.id,_that.author,_that.removed);case WaEvent_AboutChanged() when aboutChanged != null:
return aboutChanged(_that.id,_that.about);case WaEvent_ContactChanged() when contactChanged != null:
return contactChanged(_that.id,_that.name,_that.firstName,_that.removed);case WaEvent_NumberChanged() when numberChanged != null:
return numberChanged(_that.oldId,_that.newId);case WaEvent_DefaultDisappearingChanged() when defaultDisappearingChanged != null:
return defaultDisappearingChanged(_that.id,_that.seconds);case WaEvent_OwnNameChanged() when ownNameChanged != null:
return ownNameChanged(_that.name);case WaEvent_DevicesChanged() when devicesChanged != null:
return devicesChanged(_that.id);case WaEvent_SecurityCodeChanged() when securityCodeChanged != null:
return securityCodeChanged(_that.id);case WaEvent_GroupChanged() when groupChanged != null:
return groupChanged(_that.group);case WaEvent_ChatChanged() when chatChanged != null:
return chatChanged(_that.chat,_that.change);case WaEvent_LabelChanged() when labelChanged != null:
return labelChanged(_that.id,_that.name,_that.color,_that.deleted);case WaEvent_LabelAssigned() when labelAssigned != null:
return labelAssigned(_that.label,_that.chat,_that.messageId,_that.assigned);case WaEvent_QuickReplyChanged() when quickReplyChanged != null:
return quickReplyChanged(_that.id,_that.shortcut,_that.text,_that.deleted);case WaEvent_ChannelUpdated() when channelUpdated != null:
return channelUpdated(_that.channel,_that.messages);case WaEvent_CallChanged() when callChanged != null:
return callChanged(_that.call);case WaEvent_Other() when other != null:
return other(_that.kind,_that.json);case _:
  return null;

}
}

}

/// @nodoc


class WaEvent_QrCode extends WaEvent {
  const WaEvent_QrCode({required this.code, required this.validSeconds}): super._();
  

 final  String code;
 final  int validSeconds;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_QrCodeCopyWith<WaEvent_QrCode> get copyWith => _$WaEvent_QrCodeCopyWithImpl<WaEvent_QrCode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_QrCode&&(identical(other.code, code) || other.code == code)&&(identical(other.validSeconds, validSeconds) || other.validSeconds == validSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,code,validSeconds);

@override
String toString() {
  return 'WaEvent.qrCode(code: $code, validSeconds: $validSeconds)';
}


}

/// @nodoc
abstract mixin class $WaEvent_QrCodeCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_QrCodeCopyWith(WaEvent_QrCode value, $Res Function(WaEvent_QrCode) _then) = _$WaEvent_QrCodeCopyWithImpl;
@useResult
$Res call({
 String code, int validSeconds
});




}
/// @nodoc
class _$WaEvent_QrCodeCopyWithImpl<$Res>
    implements $WaEvent_QrCodeCopyWith<$Res> {
  _$WaEvent_QrCodeCopyWithImpl(this._self, this._then);

  final WaEvent_QrCode _self;
  final $Res Function(WaEvent_QrCode) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? validSeconds = null,}) {
  return _then(WaEvent_QrCode(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,validSeconds: null == validSeconds ? _self.validSeconds : validSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WaEvent_PairingCode extends WaEvent {
  const WaEvent_PairingCode({required this.code, required this.validSeconds}): super._();
  

 final  String code;
 final  int validSeconds;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_PairingCodeCopyWith<WaEvent_PairingCode> get copyWith => _$WaEvent_PairingCodeCopyWithImpl<WaEvent_PairingCode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_PairingCode&&(identical(other.code, code) || other.code == code)&&(identical(other.validSeconds, validSeconds) || other.validSeconds == validSeconds));
}


@override
int get hashCode => Object.hash(runtimeType,code,validSeconds);

@override
String toString() {
  return 'WaEvent.pairingCode(code: $code, validSeconds: $validSeconds)';
}


}

/// @nodoc
abstract mixin class $WaEvent_PairingCodeCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_PairingCodeCopyWith(WaEvent_PairingCode value, $Res Function(WaEvent_PairingCode) _then) = _$WaEvent_PairingCodeCopyWithImpl;
@useResult
$Res call({
 String code, int validSeconds
});




}
/// @nodoc
class _$WaEvent_PairingCodeCopyWithImpl<$Res>
    implements $WaEvent_PairingCodeCopyWith<$Res> {
  _$WaEvent_PairingCodeCopyWithImpl(this._self, this._then);

  final WaEvent_PairingCode _self;
  final $Res Function(WaEvent_PairingCode) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? validSeconds = null,}) {
  return _then(WaEvent_PairingCode(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,validSeconds: null == validSeconds ? _self.validSeconds : validSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WaEvent_PairingFailed extends WaEvent {
  const WaEvent_PairingFailed({required this.reason}): super._();
  

 final  String reason;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_PairingFailedCopyWith<WaEvent_PairingFailed> get copyWith => _$WaEvent_PairingFailedCopyWithImpl<WaEvent_PairingFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_PairingFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'WaEvent.pairingFailed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $WaEvent_PairingFailedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_PairingFailedCopyWith(WaEvent_PairingFailed value, $Res Function(WaEvent_PairingFailed) _then) = _$WaEvent_PairingFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$WaEvent_PairingFailedCopyWithImpl<$Res>
    implements $WaEvent_PairingFailedCopyWith<$Res> {
  _$WaEvent_PairingFailedCopyWithImpl(this._self, this._then);

  final WaEvent_PairingFailed _self;
  final $Res Function(WaEvent_PairingFailed) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(WaEvent_PairingFailed(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_Paired extends WaEvent {
  const WaEvent_Paired({required this.id, required this.lid, required this.platform}): super._();
  

 final  String id;
 final  String lid;
 final  String platform;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_PairedCopyWith<WaEvent_Paired> get copyWith => _$WaEvent_PairedCopyWithImpl<WaEvent_Paired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Paired&&(identical(other.id, id) || other.id == id)&&(identical(other.lid, lid) || other.lid == lid)&&(identical(other.platform, platform) || other.platform == platform));
}


@override
int get hashCode => Object.hash(runtimeType,id,lid,platform);

@override
String toString() {
  return 'WaEvent.paired(id: $id, lid: $lid, platform: $platform)';
}


}

/// @nodoc
abstract mixin class $WaEvent_PairedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_PairedCopyWith(WaEvent_Paired value, $Res Function(WaEvent_Paired) _then) = _$WaEvent_PairedCopyWithImpl;
@useResult
$Res call({
 String id, String lid, String platform
});




}
/// @nodoc
class _$WaEvent_PairedCopyWithImpl<$Res>
    implements $WaEvent_PairedCopyWith<$Res> {
  _$WaEvent_PairedCopyWithImpl(this._self, this._then);

  final WaEvent_Paired _self;
  final $Res Function(WaEvent_Paired) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lid = null,Object? platform = null,}) {
  return _then(WaEvent_Paired(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lid: null == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_Connected extends WaEvent {
  const WaEvent_Connected(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Connected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WaEvent.connected()';
}


}




/// @nodoc


class WaEvent_CaughtUp extends WaEvent {
  const WaEvent_CaughtUp({required this.count}): super._();
  

 final  int count;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_CaughtUpCopyWith<WaEvent_CaughtUp> get copyWith => _$WaEvent_CaughtUpCopyWithImpl<WaEvent_CaughtUp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_CaughtUp&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,count);

@override
String toString() {
  return 'WaEvent.caughtUp(count: $count)';
}


}

/// @nodoc
abstract mixin class $WaEvent_CaughtUpCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_CaughtUpCopyWith(WaEvent_CaughtUp value, $Res Function(WaEvent_CaughtUp) _then) = _$WaEvent_CaughtUpCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$WaEvent_CaughtUpCopyWithImpl<$Res>
    implements $WaEvent_CaughtUpCopyWith<$Res> {
  _$WaEvent_CaughtUpCopyWithImpl(this._self, this._then);

  final WaEvent_CaughtUp _self;
  final $Res Function(WaEvent_CaughtUp) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(WaEvent_CaughtUp(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WaEvent_Disconnected extends WaEvent {
  const WaEvent_Disconnected({required this.reason}): super._();
  

 final  String reason;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_DisconnectedCopyWith<WaEvent_Disconnected> get copyWith => _$WaEvent_DisconnectedCopyWithImpl<WaEvent_Disconnected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Disconnected&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'WaEvent.disconnected(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $WaEvent_DisconnectedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_DisconnectedCopyWith(WaEvent_Disconnected value, $Res Function(WaEvent_Disconnected) _then) = _$WaEvent_DisconnectedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$WaEvent_DisconnectedCopyWithImpl<$Res>
    implements $WaEvent_DisconnectedCopyWith<$Res> {
  _$WaEvent_DisconnectedCopyWithImpl(this._self, this._then);

  final WaEvent_Disconnected _self;
  final $Res Function(WaEvent_Disconnected) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(WaEvent_Disconnected(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_LoggedOut extends WaEvent {
  const WaEvent_LoggedOut({required this.reason, this.message}): super._();
  

 final  String reason;
 final  String? message;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_LoggedOutCopyWith<WaEvent_LoggedOut> get copyWith => _$WaEvent_LoggedOutCopyWithImpl<WaEvent_LoggedOut>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_LoggedOut&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,reason,message);

@override
String toString() {
  return 'WaEvent.loggedOut(reason: $reason, message: $message)';
}


}

/// @nodoc
abstract mixin class $WaEvent_LoggedOutCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_LoggedOutCopyWith(WaEvent_LoggedOut value, $Res Function(WaEvent_LoggedOut) _then) = _$WaEvent_LoggedOutCopyWithImpl;
@useResult
$Res call({
 String reason, String? message
});




}
/// @nodoc
class _$WaEvent_LoggedOutCopyWithImpl<$Res>
    implements $WaEvent_LoggedOutCopyWith<$Res> {
  _$WaEvent_LoggedOutCopyWithImpl(this._self, this._then);

  final WaEvent_LoggedOut _self;
  final $Res Function(WaEvent_LoggedOut) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? message = freezed,}) {
  return _then(WaEvent_LoggedOut(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class WaEvent_Banned extends WaEvent {
  const WaEvent_Banned({required this.reason, required this.seconds}): super._();
  

 final  String reason;
 final  int seconds;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_BannedCopyWith<WaEvent_Banned> get copyWith => _$WaEvent_BannedCopyWithImpl<WaEvent_Banned>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Banned&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.seconds, seconds) || other.seconds == seconds));
}


@override
int get hashCode => Object.hash(runtimeType,reason,seconds);

@override
String toString() {
  return 'WaEvent.banned(reason: $reason, seconds: $seconds)';
}


}

/// @nodoc
abstract mixin class $WaEvent_BannedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_BannedCopyWith(WaEvent_Banned value, $Res Function(WaEvent_Banned) _then) = _$WaEvent_BannedCopyWithImpl;
@useResult
$Res call({
 String reason, int seconds
});




}
/// @nodoc
class _$WaEvent_BannedCopyWithImpl<$Res>
    implements $WaEvent_BannedCopyWith<$Res> {
  _$WaEvent_BannedCopyWithImpl(this._self, this._then);

  final WaEvent_Banned _self;
  final $Res Function(WaEvent_Banned) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? seconds = null,}) {
  return _then(WaEvent_Banned(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WaEvent_ClientOutdated extends WaEvent {
  const WaEvent_ClientOutdated(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_ClientOutdated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WaEvent.clientOutdated()';
}


}




/// @nodoc


class WaEvent_Replaced extends WaEvent {
  const WaEvent_Replaced(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Replaced);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WaEvent.replaced()';
}


}




/// @nodoc


class WaEvent_Stopped extends WaEvent {
  const WaEvent_Stopped({required this.reason}): super._();
  

 final  String reason;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_StoppedCopyWith<WaEvent_Stopped> get copyWith => _$WaEvent_StoppedCopyWithImpl<WaEvent_Stopped>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Stopped&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'WaEvent.stopped(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $WaEvent_StoppedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_StoppedCopyWith(WaEvent_Stopped value, $Res Function(WaEvent_Stopped) _then) = _$WaEvent_StoppedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$WaEvent_StoppedCopyWithImpl<$Res>
    implements $WaEvent_StoppedCopyWith<$Res> {
  _$WaEvent_StoppedCopyWithImpl(this._self, this._then);

  final WaEvent_Stopped _self;
  final $Res Function(WaEvent_Stopped) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(WaEvent_Stopped(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_Message extends WaEvent {
  const WaEvent_Message({required this.message}): super._();
  

 final  Message message;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_MessageCopyWith<WaEvent_Message> get copyWith => _$WaEvent_MessageCopyWithImpl<WaEvent_Message>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Message&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'WaEvent.message(message: $message)';
}


}

/// @nodoc
abstract mixin class $WaEvent_MessageCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_MessageCopyWith(WaEvent_Message value, $Res Function(WaEvent_Message) _then) = _$WaEvent_MessageCopyWithImpl;
@useResult
$Res call({
 Message message
});




}
/// @nodoc
class _$WaEvent_MessageCopyWithImpl<$Res>
    implements $WaEvent_MessageCopyWith<$Res> {
  _$WaEvent_MessageCopyWithImpl(this._self, this._then);

  final WaEvent_Message _self;
  final $Res Function(WaEvent_Message) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(WaEvent_Message(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as Message,
  ));
}


}

/// @nodoc


class WaEvent_MessageUnreadable extends WaEvent {
  const WaEvent_MessageUnreadable({required this.key, required this.timestamp, this.pushName, required this.why}): super._();
  

 final  MessageKey key;
 final  DateTime timestamp;
 final  String? pushName;
 final  UnreadableReason why;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_MessageUnreadableCopyWith<WaEvent_MessageUnreadable> get copyWith => _$WaEvent_MessageUnreadableCopyWithImpl<WaEvent_MessageUnreadable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_MessageUnreadable&&(identical(other.key, key) || other.key == key)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.pushName, pushName) || other.pushName == pushName)&&(identical(other.why, why) || other.why == why));
}


@override
int get hashCode => Object.hash(runtimeType,key,timestamp,pushName,why);

@override
String toString() {
  return 'WaEvent.messageUnreadable(key: $key, timestamp: $timestamp, pushName: $pushName, why: $why)';
}


}

/// @nodoc
abstract mixin class $WaEvent_MessageUnreadableCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_MessageUnreadableCopyWith(WaEvent_MessageUnreadable value, $Res Function(WaEvent_MessageUnreadable) _then) = _$WaEvent_MessageUnreadableCopyWithImpl;
@useResult
$Res call({
 MessageKey key, DateTime timestamp, String? pushName, UnreadableReason why
});




}
/// @nodoc
class _$WaEvent_MessageUnreadableCopyWithImpl<$Res>
    implements $WaEvent_MessageUnreadableCopyWith<$Res> {
  _$WaEvent_MessageUnreadableCopyWithImpl(this._self, this._then);

  final WaEvent_MessageUnreadable _self;
  final $Res Function(WaEvent_MessageUnreadable) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? timestamp = null,Object? pushName = freezed,Object? why = null,}) {
  return _then(WaEvent_MessageUnreadable(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as MessageKey,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,pushName: freezed == pushName ? _self.pushName : pushName // ignore: cast_nullable_to_non_nullable
as String?,why: null == why ? _self.why : why // ignore: cast_nullable_to_non_nullable
as UnreadableReason,
  ));
}


}

/// @nodoc


class WaEvent_Receipt extends WaEvent {
  const WaEvent_Receipt({required this.receipt}): super._();
  

 final  Receipt receipt;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_ReceiptCopyWith<WaEvent_Receipt> get copyWith => _$WaEvent_ReceiptCopyWithImpl<WaEvent_Receipt>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Receipt&&(identical(other.receipt, receipt) || other.receipt == receipt));
}


@override
int get hashCode => Object.hash(runtimeType,receipt);

@override
String toString() {
  return 'WaEvent.receipt(receipt: $receipt)';
}


}

/// @nodoc
abstract mixin class $WaEvent_ReceiptCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_ReceiptCopyWith(WaEvent_Receipt value, $Res Function(WaEvent_Receipt) _then) = _$WaEvent_ReceiptCopyWithImpl;
@useResult
$Res call({
 Receipt receipt
});


$ReceiptCopyWith<$Res> get receipt;

}
/// @nodoc
class _$WaEvent_ReceiptCopyWithImpl<$Res>
    implements $WaEvent_ReceiptCopyWith<$Res> {
  _$WaEvent_ReceiptCopyWithImpl(this._self, this._then);

  final WaEvent_Receipt _self;
  final $Res Function(WaEvent_Receipt) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? receipt = null,}) {
  return _then(WaEvent_Receipt(
receipt: null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as Receipt,
  ));
}

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReceiptCopyWith<$Res> get receipt {
  
  return $ReceiptCopyWith<$Res>(_self.receipt, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}

/// @nodoc


class WaEvent_MessageAccepted extends WaEvent {
  const WaEvent_MessageAccepted({required this.chat, required this.id, this.error}): super._();
  

 final  String chat;
 final  String id;
 final  String? error;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_MessageAcceptedCopyWith<WaEvent_MessageAccepted> get copyWith => _$WaEvent_MessageAcceptedCopyWithImpl<WaEvent_MessageAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_MessageAccepted&&(identical(other.chat, chat) || other.chat == chat)&&(identical(other.id, id) || other.id == id)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,chat,id,error);

@override
String toString() {
  return 'WaEvent.messageAccepted(chat: $chat, id: $id, error: $error)';
}


}

/// @nodoc
abstract mixin class $WaEvent_MessageAcceptedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_MessageAcceptedCopyWith(WaEvent_MessageAccepted value, $Res Function(WaEvent_MessageAccepted) _then) = _$WaEvent_MessageAcceptedCopyWithImpl;
@useResult
$Res call({
 String chat, String id, String? error
});




}
/// @nodoc
class _$WaEvent_MessageAcceptedCopyWithImpl<$Res>
    implements $WaEvent_MessageAcceptedCopyWith<$Res> {
  _$WaEvent_MessageAcceptedCopyWithImpl(this._self, this._then);

  final WaEvent_MessageAccepted _self;
  final $Res Function(WaEvent_MessageAccepted) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chat = null,Object? id = null,Object? error = freezed,}) {
  return _then(WaEvent_MessageAccepted(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class WaEvent_History extends WaEvent {
  const WaEvent_History({required this.history}): super._();
  

 final  History history;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_HistoryCopyWith<WaEvent_History> get copyWith => _$WaEvent_HistoryCopyWithImpl<WaEvent_History>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_History&&(identical(other.history, history) || other.history == history));
}


@override
int get hashCode => Object.hash(runtimeType,history);

@override
String toString() {
  return 'WaEvent.history(history: $history)';
}


}

/// @nodoc
abstract mixin class $WaEvent_HistoryCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_HistoryCopyWith(WaEvent_History value, $Res Function(WaEvent_History) _then) = _$WaEvent_HistoryCopyWithImpl;
@useResult
$Res call({
 History history
});




}
/// @nodoc
class _$WaEvent_HistoryCopyWithImpl<$Res>
    implements $WaEvent_HistoryCopyWith<$Res> {
  _$WaEvent_HistoryCopyWithImpl(this._self, this._then);

  final WaEvent_History _self;
  final $Res Function(WaEvent_History) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? history = null,}) {
  return _then(WaEvent_History(
history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as History,
  ));
}


}

/// @nodoc


class WaEvent_MessageStarred extends WaEvent {
  const WaEvent_MessageStarred({required this.key, required this.starred}): super._();
  

 final  MessageKey key;
 final  bool starred;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_MessageStarredCopyWith<WaEvent_MessageStarred> get copyWith => _$WaEvent_MessageStarredCopyWithImpl<WaEvent_MessageStarred>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_MessageStarred&&(identical(other.key, key) || other.key == key)&&(identical(other.starred, starred) || other.starred == starred));
}


@override
int get hashCode => Object.hash(runtimeType,key,starred);

@override
String toString() {
  return 'WaEvent.messageStarred(key: $key, starred: $starred)';
}


}

/// @nodoc
abstract mixin class $WaEvent_MessageStarredCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_MessageStarredCopyWith(WaEvent_MessageStarred value, $Res Function(WaEvent_MessageStarred) _then) = _$WaEvent_MessageStarredCopyWithImpl;
@useResult
$Res call({
 MessageKey key, bool starred
});




}
/// @nodoc
class _$WaEvent_MessageStarredCopyWithImpl<$Res>
    implements $WaEvent_MessageStarredCopyWith<$Res> {
  _$WaEvent_MessageStarredCopyWithImpl(this._self, this._then);

  final WaEvent_MessageStarred _self;
  final $Res Function(WaEvent_MessageStarred) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? starred = null,}) {
  return _then(WaEvent_MessageStarred(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as MessageKey,starred: null == starred ? _self.starred : starred // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class WaEvent_MessageDeletedForMe extends WaEvent {
  const WaEvent_MessageDeletedForMe({required this.key}): super._();
  

 final  MessageKey key;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_MessageDeletedForMeCopyWith<WaEvent_MessageDeletedForMe> get copyWith => _$WaEvent_MessageDeletedForMeCopyWithImpl<WaEvent_MessageDeletedForMe>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_MessageDeletedForMe&&(identical(other.key, key) || other.key == key));
}


@override
int get hashCode => Object.hash(runtimeType,key);

@override
String toString() {
  return 'WaEvent.messageDeletedForMe(key: $key)';
}


}

/// @nodoc
abstract mixin class $WaEvent_MessageDeletedForMeCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_MessageDeletedForMeCopyWith(WaEvent_MessageDeletedForMe value, $Res Function(WaEvent_MessageDeletedForMe) _then) = _$WaEvent_MessageDeletedForMeCopyWithImpl;
@useResult
$Res call({
 MessageKey key
});




}
/// @nodoc
class _$WaEvent_MessageDeletedForMeCopyWithImpl<$Res>
    implements $WaEvent_MessageDeletedForMeCopyWith<$Res> {
  _$WaEvent_MessageDeletedForMeCopyWithImpl(this._self, this._then);

  final WaEvent_MessageDeletedForMe _self;
  final $Res Function(WaEvent_MessageDeletedForMe) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(WaEvent_MessageDeletedForMe(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as MessageKey,
  ));
}


}

/// @nodoc


class WaEvent_Typing extends WaEvent {
  const WaEvent_Typing({required this.chat, required this.sender, required this.state}): super._();
  

 final  String chat;
 final  String sender;
 final  TypingState state;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_TypingCopyWith<WaEvent_Typing> get copyWith => _$WaEvent_TypingCopyWithImpl<WaEvent_Typing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Typing&&(identical(other.chat, chat) || other.chat == chat)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode => Object.hash(runtimeType,chat,sender,state);

@override
String toString() {
  return 'WaEvent.typing(chat: $chat, sender: $sender, state: $state)';
}


}

/// @nodoc
abstract mixin class $WaEvent_TypingCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_TypingCopyWith(WaEvent_Typing value, $Res Function(WaEvent_Typing) _then) = _$WaEvent_TypingCopyWithImpl;
@useResult
$Res call({
 String chat, String sender, TypingState state
});




}
/// @nodoc
class _$WaEvent_TypingCopyWithImpl<$Res>
    implements $WaEvent_TypingCopyWith<$Res> {
  _$WaEvent_TypingCopyWithImpl(this._self, this._then);

  final WaEvent_Typing _self;
  final $Res Function(WaEvent_Typing) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chat = null,Object? sender = null,Object? state = null,}) {
  return _then(WaEvent_Typing(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as String,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as TypingState,
  ));
}


}

/// @nodoc


class WaEvent_PresenceChanged extends WaEvent {
  const WaEvent_PresenceChanged({required this.id, required this.online, this.lastSeen}): super._();
  

 final  String id;
 final  bool online;
 final  DateTime? lastSeen;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_PresenceChangedCopyWith<WaEvent_PresenceChanged> get copyWith => _$WaEvent_PresenceChangedCopyWithImpl<WaEvent_PresenceChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_PresenceChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.online, online) || other.online == online)&&(identical(other.lastSeen, lastSeen) || other.lastSeen == lastSeen));
}


@override
int get hashCode => Object.hash(runtimeType,id,online,lastSeen);

@override
String toString() {
  return 'WaEvent.presenceChanged(id: $id, online: $online, lastSeen: $lastSeen)';
}


}

/// @nodoc
abstract mixin class $WaEvent_PresenceChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_PresenceChangedCopyWith(WaEvent_PresenceChanged value, $Res Function(WaEvent_PresenceChanged) _then) = _$WaEvent_PresenceChangedCopyWithImpl;
@useResult
$Res call({
 String id, bool online, DateTime? lastSeen
});




}
/// @nodoc
class _$WaEvent_PresenceChangedCopyWithImpl<$Res>
    implements $WaEvent_PresenceChangedCopyWith<$Res> {
  _$WaEvent_PresenceChangedCopyWithImpl(this._self, this._then);

  final WaEvent_PresenceChanged _self;
  final $Res Function(WaEvent_PresenceChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? online = null,Object? lastSeen = freezed,}) {
  return _then(WaEvent_PresenceChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class WaEvent_PictureChanged extends WaEvent {
  const WaEvent_PictureChanged({required this.id, this.author, required this.removed}): super._();
  

 final  String id;
 final  String? author;
 final  bool removed;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_PictureChangedCopyWith<WaEvent_PictureChanged> get copyWith => _$WaEvent_PictureChangedCopyWithImpl<WaEvent_PictureChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_PictureChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.author, author) || other.author == author)&&(identical(other.removed, removed) || other.removed == removed));
}


@override
int get hashCode => Object.hash(runtimeType,id,author,removed);

@override
String toString() {
  return 'WaEvent.pictureChanged(id: $id, author: $author, removed: $removed)';
}


}

/// @nodoc
abstract mixin class $WaEvent_PictureChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_PictureChangedCopyWith(WaEvent_PictureChanged value, $Res Function(WaEvent_PictureChanged) _then) = _$WaEvent_PictureChangedCopyWithImpl;
@useResult
$Res call({
 String id, String? author, bool removed
});




}
/// @nodoc
class _$WaEvent_PictureChangedCopyWithImpl<$Res>
    implements $WaEvent_PictureChangedCopyWith<$Res> {
  _$WaEvent_PictureChangedCopyWithImpl(this._self, this._then);

  final WaEvent_PictureChanged _self;
  final $Res Function(WaEvent_PictureChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? author = freezed,Object? removed = null,}) {
  return _then(WaEvent_PictureChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class WaEvent_AboutChanged extends WaEvent {
  const WaEvent_AboutChanged({required this.id, required this.about}): super._();
  

 final  String id;
 final  String about;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_AboutChangedCopyWith<WaEvent_AboutChanged> get copyWith => _$WaEvent_AboutChangedCopyWithImpl<WaEvent_AboutChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_AboutChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.about, about) || other.about == about));
}


@override
int get hashCode => Object.hash(runtimeType,id,about);

@override
String toString() {
  return 'WaEvent.aboutChanged(id: $id, about: $about)';
}


}

/// @nodoc
abstract mixin class $WaEvent_AboutChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_AboutChangedCopyWith(WaEvent_AboutChanged value, $Res Function(WaEvent_AboutChanged) _then) = _$WaEvent_AboutChangedCopyWithImpl;
@useResult
$Res call({
 String id, String about
});




}
/// @nodoc
class _$WaEvent_AboutChangedCopyWithImpl<$Res>
    implements $WaEvent_AboutChangedCopyWith<$Res> {
  _$WaEvent_AboutChangedCopyWithImpl(this._self, this._then);

  final WaEvent_AboutChanged _self;
  final $Res Function(WaEvent_AboutChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? about = null,}) {
  return _then(WaEvent_AboutChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,about: null == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_ContactChanged extends WaEvent {
  const WaEvent_ContactChanged({required this.id, this.name, this.firstName, required this.removed}): super._();
  

 final  String id;
 final  String? name;
 final  String? firstName;
 final  bool removed;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_ContactChangedCopyWith<WaEvent_ContactChanged> get copyWith => _$WaEvent_ContactChangedCopyWithImpl<WaEvent_ContactChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_ContactChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.removed, removed) || other.removed == removed));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,firstName,removed);

@override
String toString() {
  return 'WaEvent.contactChanged(id: $id, name: $name, firstName: $firstName, removed: $removed)';
}


}

/// @nodoc
abstract mixin class $WaEvent_ContactChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_ContactChangedCopyWith(WaEvent_ContactChanged value, $Res Function(WaEvent_ContactChanged) _then) = _$WaEvent_ContactChangedCopyWithImpl;
@useResult
$Res call({
 String id, String? name, String? firstName, bool removed
});




}
/// @nodoc
class _$WaEvent_ContactChangedCopyWithImpl<$Res>
    implements $WaEvent_ContactChangedCopyWith<$Res> {
  _$WaEvent_ContactChangedCopyWithImpl(this._self, this._then);

  final WaEvent_ContactChanged _self;
  final $Res Function(WaEvent_ContactChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? firstName = freezed,Object? removed = null,}) {
  return _then(WaEvent_ContactChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class WaEvent_NumberChanged extends WaEvent {
  const WaEvent_NumberChanged({required this.oldId, required this.newId}): super._();
  

 final  String oldId;
 final  String newId;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_NumberChangedCopyWith<WaEvent_NumberChanged> get copyWith => _$WaEvent_NumberChangedCopyWithImpl<WaEvent_NumberChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_NumberChanged&&(identical(other.oldId, oldId) || other.oldId == oldId)&&(identical(other.newId, newId) || other.newId == newId));
}


@override
int get hashCode => Object.hash(runtimeType,oldId,newId);

@override
String toString() {
  return 'WaEvent.numberChanged(oldId: $oldId, newId: $newId)';
}


}

/// @nodoc
abstract mixin class $WaEvent_NumberChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_NumberChangedCopyWith(WaEvent_NumberChanged value, $Res Function(WaEvent_NumberChanged) _then) = _$WaEvent_NumberChangedCopyWithImpl;
@useResult
$Res call({
 String oldId, String newId
});




}
/// @nodoc
class _$WaEvent_NumberChangedCopyWithImpl<$Res>
    implements $WaEvent_NumberChangedCopyWith<$Res> {
  _$WaEvent_NumberChangedCopyWithImpl(this._self, this._then);

  final WaEvent_NumberChanged _self;
  final $Res Function(WaEvent_NumberChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? oldId = null,Object? newId = null,}) {
  return _then(WaEvent_NumberChanged(
oldId: null == oldId ? _self.oldId : oldId // ignore: cast_nullable_to_non_nullable
as String,newId: null == newId ? _self.newId : newId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_DefaultDisappearingChanged extends WaEvent {
  const WaEvent_DefaultDisappearingChanged({required this.id, required this.seconds}): super._();
  

 final  String id;
 final  int seconds;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_DefaultDisappearingChangedCopyWith<WaEvent_DefaultDisappearingChanged> get copyWith => _$WaEvent_DefaultDisappearingChangedCopyWithImpl<WaEvent_DefaultDisappearingChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_DefaultDisappearingChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.seconds, seconds) || other.seconds == seconds));
}


@override
int get hashCode => Object.hash(runtimeType,id,seconds);

@override
String toString() {
  return 'WaEvent.defaultDisappearingChanged(id: $id, seconds: $seconds)';
}


}

/// @nodoc
abstract mixin class $WaEvent_DefaultDisappearingChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_DefaultDisappearingChangedCopyWith(WaEvent_DefaultDisappearingChanged value, $Res Function(WaEvent_DefaultDisappearingChanged) _then) = _$WaEvent_DefaultDisappearingChangedCopyWithImpl;
@useResult
$Res call({
 String id, int seconds
});




}
/// @nodoc
class _$WaEvent_DefaultDisappearingChangedCopyWithImpl<$Res>
    implements $WaEvent_DefaultDisappearingChangedCopyWith<$Res> {
  _$WaEvent_DefaultDisappearingChangedCopyWithImpl(this._self, this._then);

  final WaEvent_DefaultDisappearingChanged _self;
  final $Res Function(WaEvent_DefaultDisappearingChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? seconds = null,}) {
  return _then(WaEvent_DefaultDisappearingChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,seconds: null == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WaEvent_OwnNameChanged extends WaEvent {
  const WaEvent_OwnNameChanged({required this.name}): super._();
  

 final  String name;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_OwnNameChangedCopyWith<WaEvent_OwnNameChanged> get copyWith => _$WaEvent_OwnNameChangedCopyWithImpl<WaEvent_OwnNameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_OwnNameChanged&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'WaEvent.ownNameChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class $WaEvent_OwnNameChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_OwnNameChangedCopyWith(WaEvent_OwnNameChanged value, $Res Function(WaEvent_OwnNameChanged) _then) = _$WaEvent_OwnNameChangedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$WaEvent_OwnNameChangedCopyWithImpl<$Res>
    implements $WaEvent_OwnNameChangedCopyWith<$Res> {
  _$WaEvent_OwnNameChangedCopyWithImpl(this._self, this._then);

  final WaEvent_OwnNameChanged _self;
  final $Res Function(WaEvent_OwnNameChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(WaEvent_OwnNameChanged(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_DevicesChanged extends WaEvent {
  const WaEvent_DevicesChanged({required this.id}): super._();
  

 final  String id;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_DevicesChangedCopyWith<WaEvent_DevicesChanged> get copyWith => _$WaEvent_DevicesChangedCopyWithImpl<WaEvent_DevicesChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_DevicesChanged&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'WaEvent.devicesChanged(id: $id)';
}


}

/// @nodoc
abstract mixin class $WaEvent_DevicesChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_DevicesChangedCopyWith(WaEvent_DevicesChanged value, $Res Function(WaEvent_DevicesChanged) _then) = _$WaEvent_DevicesChangedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WaEvent_DevicesChangedCopyWithImpl<$Res>
    implements $WaEvent_DevicesChangedCopyWith<$Res> {
  _$WaEvent_DevicesChangedCopyWithImpl(this._self, this._then);

  final WaEvent_DevicesChanged _self;
  final $Res Function(WaEvent_DevicesChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WaEvent_DevicesChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_SecurityCodeChanged extends WaEvent {
  const WaEvent_SecurityCodeChanged({required this.id}): super._();
  

 final  String id;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_SecurityCodeChangedCopyWith<WaEvent_SecurityCodeChanged> get copyWith => _$WaEvent_SecurityCodeChangedCopyWithImpl<WaEvent_SecurityCodeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_SecurityCodeChanged&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'WaEvent.securityCodeChanged(id: $id)';
}


}

/// @nodoc
abstract mixin class $WaEvent_SecurityCodeChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_SecurityCodeChangedCopyWith(WaEvent_SecurityCodeChanged value, $Res Function(WaEvent_SecurityCodeChanged) _then) = _$WaEvent_SecurityCodeChangedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$WaEvent_SecurityCodeChangedCopyWithImpl<$Res>
    implements $WaEvent_SecurityCodeChangedCopyWith<$Res> {
  _$WaEvent_SecurityCodeChangedCopyWithImpl(this._self, this._then);

  final WaEvent_SecurityCodeChanged _self;
  final $Res Function(WaEvent_SecurityCodeChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WaEvent_SecurityCodeChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WaEvent_GroupChanged extends WaEvent {
  const WaEvent_GroupChanged({required this.group}): super._();
  

 final  GroupChange group;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_GroupChangedCopyWith<WaEvent_GroupChanged> get copyWith => _$WaEvent_GroupChangedCopyWithImpl<WaEvent_GroupChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_GroupChanged&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'WaEvent.groupChanged(group: $group)';
}


}

/// @nodoc
abstract mixin class $WaEvent_GroupChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_GroupChangedCopyWith(WaEvent_GroupChanged value, $Res Function(WaEvent_GroupChanged) _then) = _$WaEvent_GroupChangedCopyWithImpl;
@useResult
$Res call({
 GroupChange group
});


$GroupChangeCopyWith<$Res> get group;

}
/// @nodoc
class _$WaEvent_GroupChangedCopyWithImpl<$Res>
    implements $WaEvent_GroupChangedCopyWith<$Res> {
  _$WaEvent_GroupChangedCopyWithImpl(this._self, this._then);

  final WaEvent_GroupChanged _self;
  final $Res Function(WaEvent_GroupChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(WaEvent_GroupChanged(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as GroupChange,
  ));
}

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GroupChangeCopyWith<$Res> get group {
  
  return $GroupChangeCopyWith<$Res>(_self.group, (value) {
    return _then(_self.copyWith(group: value));
  });
}
}

/// @nodoc


class WaEvent_ChatChanged extends WaEvent {
  const WaEvent_ChatChanged({required this.chat, required this.change}): super._();
  

 final  String chat;
 final  ChatChange change;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_ChatChangedCopyWith<WaEvent_ChatChanged> get copyWith => _$WaEvent_ChatChangedCopyWithImpl<WaEvent_ChatChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_ChatChanged&&(identical(other.chat, chat) || other.chat == chat)&&(identical(other.change, change) || other.change == change));
}


@override
int get hashCode => Object.hash(runtimeType,chat,change);

@override
String toString() {
  return 'WaEvent.chatChanged(chat: $chat, change: $change)';
}


}

/// @nodoc
abstract mixin class $WaEvent_ChatChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_ChatChangedCopyWith(WaEvent_ChatChanged value, $Res Function(WaEvent_ChatChanged) _then) = _$WaEvent_ChatChangedCopyWithImpl;
@useResult
$Res call({
 String chat, ChatChange change
});


$ChatChangeCopyWith<$Res> get change;

}
/// @nodoc
class _$WaEvent_ChatChangedCopyWithImpl<$Res>
    implements $WaEvent_ChatChangedCopyWith<$Res> {
  _$WaEvent_ChatChangedCopyWithImpl(this._self, this._then);

  final WaEvent_ChatChanged _self;
  final $Res Function(WaEvent_ChatChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chat = null,Object? change = null,}) {
  return _then(WaEvent_ChatChanged(
chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as String,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as ChatChange,
  ));
}

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatChangeCopyWith<$Res> get change {
  
  return $ChatChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}

/// @nodoc


class WaEvent_LabelChanged extends WaEvent {
  const WaEvent_LabelChanged({required this.id, this.name, this.color, required this.deleted}): super._();
  

 final  String id;
 final  String? name;
 final  int? color;
 final  bool deleted;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_LabelChangedCopyWith<WaEvent_LabelChanged> get copyWith => _$WaEvent_LabelChangedCopyWithImpl<WaEvent_LabelChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_LabelChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.deleted, deleted) || other.deleted == deleted));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,color,deleted);

@override
String toString() {
  return 'WaEvent.labelChanged(id: $id, name: $name, color: $color, deleted: $deleted)';
}


}

/// @nodoc
abstract mixin class $WaEvent_LabelChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_LabelChangedCopyWith(WaEvent_LabelChanged value, $Res Function(WaEvent_LabelChanged) _then) = _$WaEvent_LabelChangedCopyWithImpl;
@useResult
$Res call({
 String id, String? name, int? color, bool deleted
});




}
/// @nodoc
class _$WaEvent_LabelChangedCopyWithImpl<$Res>
    implements $WaEvent_LabelChangedCopyWith<$Res> {
  _$WaEvent_LabelChangedCopyWithImpl(this._self, this._then);

  final WaEvent_LabelChanged _self;
  final $Res Function(WaEvent_LabelChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? color = freezed,Object? deleted = null,}) {
  return _then(WaEvent_LabelChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int?,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class WaEvent_LabelAssigned extends WaEvent {
  const WaEvent_LabelAssigned({required this.label, required this.chat, this.messageId, required this.assigned}): super._();
  

 final  String label;
 final  String chat;
 final  String? messageId;
 final  bool assigned;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_LabelAssignedCopyWith<WaEvent_LabelAssigned> get copyWith => _$WaEvent_LabelAssignedCopyWithImpl<WaEvent_LabelAssigned>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_LabelAssigned&&(identical(other.label, label) || other.label == label)&&(identical(other.chat, chat) || other.chat == chat)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.assigned, assigned) || other.assigned == assigned));
}


@override
int get hashCode => Object.hash(runtimeType,label,chat,messageId,assigned);

@override
String toString() {
  return 'WaEvent.labelAssigned(label: $label, chat: $chat, messageId: $messageId, assigned: $assigned)';
}


}

/// @nodoc
abstract mixin class $WaEvent_LabelAssignedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_LabelAssignedCopyWith(WaEvent_LabelAssigned value, $Res Function(WaEvent_LabelAssigned) _then) = _$WaEvent_LabelAssignedCopyWithImpl;
@useResult
$Res call({
 String label, String chat, String? messageId, bool assigned
});




}
/// @nodoc
class _$WaEvent_LabelAssignedCopyWithImpl<$Res>
    implements $WaEvent_LabelAssignedCopyWith<$Res> {
  _$WaEvent_LabelAssignedCopyWithImpl(this._self, this._then);

  final WaEvent_LabelAssigned _self;
  final $Res Function(WaEvent_LabelAssigned) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? label = null,Object? chat = null,Object? messageId = freezed,Object? assigned = null,}) {
  return _then(WaEvent_LabelAssigned(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,chat: null == chat ? _self.chat : chat // ignore: cast_nullable_to_non_nullable
as String,messageId: freezed == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String?,assigned: null == assigned ? _self.assigned : assigned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class WaEvent_QuickReplyChanged extends WaEvent {
  const WaEvent_QuickReplyChanged({required this.id, this.shortcut, this.text, required this.deleted}): super._();
  

 final  String id;
 final  String? shortcut;
 final  String? text;
 final  bool deleted;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_QuickReplyChangedCopyWith<WaEvent_QuickReplyChanged> get copyWith => _$WaEvent_QuickReplyChangedCopyWithImpl<WaEvent_QuickReplyChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_QuickReplyChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.shortcut, shortcut) || other.shortcut == shortcut)&&(identical(other.text, text) || other.text == text)&&(identical(other.deleted, deleted) || other.deleted == deleted));
}


@override
int get hashCode => Object.hash(runtimeType,id,shortcut,text,deleted);

@override
String toString() {
  return 'WaEvent.quickReplyChanged(id: $id, shortcut: $shortcut, text: $text, deleted: $deleted)';
}


}

/// @nodoc
abstract mixin class $WaEvent_QuickReplyChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_QuickReplyChangedCopyWith(WaEvent_QuickReplyChanged value, $Res Function(WaEvent_QuickReplyChanged) _then) = _$WaEvent_QuickReplyChangedCopyWithImpl;
@useResult
$Res call({
 String id, String? shortcut, String? text, bool deleted
});




}
/// @nodoc
class _$WaEvent_QuickReplyChangedCopyWithImpl<$Res>
    implements $WaEvent_QuickReplyChangedCopyWith<$Res> {
  _$WaEvent_QuickReplyChangedCopyWithImpl(this._self, this._then);

  final WaEvent_QuickReplyChanged _self;
  final $Res Function(WaEvent_QuickReplyChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shortcut = freezed,Object? text = freezed,Object? deleted = null,}) {
  return _then(WaEvent_QuickReplyChanged(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shortcut: freezed == shortcut ? _self.shortcut : shortcut // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class WaEvent_ChannelUpdated extends WaEvent {
  const WaEvent_ChannelUpdated({required this.channel, required final  List<ChannelMessageCounts> messages}): _messages = messages,super._();
  

 final  String channel;
 final  List<ChannelMessageCounts> _messages;
 List<ChannelMessageCounts> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_ChannelUpdatedCopyWith<WaEvent_ChannelUpdated> get copyWith => _$WaEvent_ChannelUpdatedCopyWithImpl<WaEvent_ChannelUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_ChannelUpdated&&(identical(other.channel, channel) || other.channel == channel)&&const DeepCollectionEquality().equals(other._messages, _messages));
}


@override
int get hashCode => Object.hash(runtimeType,channel,const DeepCollectionEquality().hash(_messages));

@override
String toString() {
  return 'WaEvent.channelUpdated(channel: $channel, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $WaEvent_ChannelUpdatedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_ChannelUpdatedCopyWith(WaEvent_ChannelUpdated value, $Res Function(WaEvent_ChannelUpdated) _then) = _$WaEvent_ChannelUpdatedCopyWithImpl;
@useResult
$Res call({
 String channel, List<ChannelMessageCounts> messages
});




}
/// @nodoc
class _$WaEvent_ChannelUpdatedCopyWithImpl<$Res>
    implements $WaEvent_ChannelUpdatedCopyWith<$Res> {
  _$WaEvent_ChannelUpdatedCopyWithImpl(this._self, this._then);

  final WaEvent_ChannelUpdated _self;
  final $Res Function(WaEvent_ChannelUpdated) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? channel = null,Object? messages = null,}) {
  return _then(WaEvent_ChannelUpdated(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChannelMessageCounts>,
  ));
}


}

/// @nodoc


class WaEvent_CallChanged extends WaEvent {
  const WaEvent_CallChanged({required this.call}): super._();
  

 final  CallChange call;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_CallChangedCopyWith<WaEvent_CallChanged> get copyWith => _$WaEvent_CallChangedCopyWithImpl<WaEvent_CallChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_CallChanged&&(identical(other.call, call) || other.call == call));
}


@override
int get hashCode => Object.hash(runtimeType,call);

@override
String toString() {
  return 'WaEvent.callChanged(call: $call)';
}


}

/// @nodoc
abstract mixin class $WaEvent_CallChangedCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_CallChangedCopyWith(WaEvent_CallChanged value, $Res Function(WaEvent_CallChanged) _then) = _$WaEvent_CallChangedCopyWithImpl;
@useResult
$Res call({
 CallChange call
});




}
/// @nodoc
class _$WaEvent_CallChangedCopyWithImpl<$Res>
    implements $WaEvent_CallChangedCopyWith<$Res> {
  _$WaEvent_CallChangedCopyWithImpl(this._self, this._then);

  final WaEvent_CallChanged _self;
  final $Res Function(WaEvent_CallChanged) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? call = null,}) {
  return _then(WaEvent_CallChanged(
call: null == call ? _self.call : call // ignore: cast_nullable_to_non_nullable
as CallChange,
  ));
}


}

/// @nodoc


class WaEvent_Other extends WaEvent {
  const WaEvent_Other({required this.kind, required this.json}): super._();
  

 final  String kind;
 final  String json;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaEvent_OtherCopyWith<WaEvent_Other> get copyWith => _$WaEvent_OtherCopyWithImpl<WaEvent_Other>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaEvent_Other&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.json, json) || other.json == json));
}


@override
int get hashCode => Object.hash(runtimeType,kind,json);

@override
String toString() {
  return 'WaEvent.other(kind: $kind, json: $json)';
}


}

/// @nodoc
abstract mixin class $WaEvent_OtherCopyWith<$Res> implements $WaEventCopyWith<$Res> {
  factory $WaEvent_OtherCopyWith(WaEvent_Other value, $Res Function(WaEvent_Other) _then) = _$WaEvent_OtherCopyWithImpl;
@useResult
$Res call({
 String kind, String json
});




}
/// @nodoc
class _$WaEvent_OtherCopyWithImpl<$Res>
    implements $WaEvent_OtherCopyWith<$Res> {
  _$WaEvent_OtherCopyWithImpl(this._self, this._then);

  final WaEvent_Other _self;
  final $Res Function(WaEvent_Other) _then;

/// Create a copy of WaEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? json = null,}) {
  return _then(WaEvent_Other(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,json: null == json ? _self.json : json // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
