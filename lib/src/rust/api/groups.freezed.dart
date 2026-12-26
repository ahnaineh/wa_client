// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'groups.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Group {

 String get id; String? get name; String? get description; GroupKind get kind;/// The community it belongs to.
 String? get community; String? get creator; DateTime? get created; List<GroupMember> get members; int get memberCount;/// Only admins may change the name, picture and description.
 bool get infoLocked;/// Only admins may send messages.
 bool get adminsOnly;/// Only admins may add members.
 bool get addingRestricted;/// Admins must approve new members.
 bool get approvalRequired;/// Seconds until messages disappear.
 int? get disappearsAfter; bool get suspended;
/// Create a copy of Group
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupCopyWith<Group> get copyWith => _$GroupCopyWithImpl<Group>(this as Group, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Group&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.community, community) || other.community == community)&&(identical(other.creator, creator) || other.creator == creator)&&(identical(other.created, created) || other.created == created)&&const DeepCollectionEquality().equals(other.members, members)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.infoLocked, infoLocked) || other.infoLocked == infoLocked)&&(identical(other.adminsOnly, adminsOnly) || other.adminsOnly == adminsOnly)&&(identical(other.addingRestricted, addingRestricted) || other.addingRestricted == addingRestricted)&&(identical(other.approvalRequired, approvalRequired) || other.approvalRequired == approvalRequired)&&(identical(other.disappearsAfter, disappearsAfter) || other.disappearsAfter == disappearsAfter)&&(identical(other.suspended, suspended) || other.suspended == suspended));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,kind,community,creator,created,const DeepCollectionEquality().hash(members),memberCount,infoLocked,adminsOnly,addingRestricted,approvalRequired,disappearsAfter,suspended);

@override
String toString() {
  return 'Group(id: $id, name: $name, description: $description, kind: $kind, community: $community, creator: $creator, created: $created, members: $members, memberCount: $memberCount, infoLocked: $infoLocked, adminsOnly: $adminsOnly, addingRestricted: $addingRestricted, approvalRequired: $approvalRequired, disappearsAfter: $disappearsAfter, suspended: $suspended)';
}


}

/// @nodoc
abstract mixin class $GroupCopyWith<$Res>  {
  factory $GroupCopyWith(Group value, $Res Function(Group) _then) = _$GroupCopyWithImpl;
@useResult
$Res call({
 String id, String? name, String? description, GroupKind kind, String? community, String? creator, DateTime? created, List<GroupMember> members, int memberCount, bool infoLocked, bool adminsOnly, bool addingRestricted, bool approvalRequired, int? disappearsAfter, bool suspended
});




}
/// @nodoc
class _$GroupCopyWithImpl<$Res>
    implements $GroupCopyWith<$Res> {
  _$GroupCopyWithImpl(this._self, this._then);

  final Group _self;
  final $Res Function(Group) _then;

/// Create a copy of Group
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? description = freezed,Object? kind = null,Object? community = freezed,Object? creator = freezed,Object? created = freezed,Object? members = null,Object? memberCount = null,Object? infoLocked = null,Object? adminsOnly = null,Object? addingRestricted = null,Object? approvalRequired = null,Object? disappearsAfter = freezed,Object? suspended = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GroupKind,community: freezed == community ? _self.community : community // ignore: cast_nullable_to_non_nullable
as String?,creator: freezed == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as String?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as DateTime?,members: null == members ? _self.members : members // ignore: cast_nullable_to_non_nullable
as List<GroupMember>,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,infoLocked: null == infoLocked ? _self.infoLocked : infoLocked // ignore: cast_nullable_to_non_nullable
as bool,adminsOnly: null == adminsOnly ? _self.adminsOnly : adminsOnly // ignore: cast_nullable_to_non_nullable
as bool,addingRestricted: null == addingRestricted ? _self.addingRestricted : addingRestricted // ignore: cast_nullable_to_non_nullable
as bool,approvalRequired: null == approvalRequired ? _self.approvalRequired : approvalRequired // ignore: cast_nullable_to_non_nullable
as bool,disappearsAfter: freezed == disappearsAfter ? _self.disappearsAfter : disappearsAfter // ignore: cast_nullable_to_non_nullable
as int?,suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Group].
extension GroupPatterns on Group {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Group value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Group() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Group value)  $default,){
final _that = this;
switch (_that) {
case _Group():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Group value)?  $default,){
final _that = this;
switch (_that) {
case _Group() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? name,  String? description,  GroupKind kind,  String? community,  String? creator,  DateTime? created,  List<GroupMember> members,  int memberCount,  bool infoLocked,  bool adminsOnly,  bool addingRestricted,  bool approvalRequired,  int? disappearsAfter,  bool suspended)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Group() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.kind,_that.community,_that.creator,_that.created,_that.members,_that.memberCount,_that.infoLocked,_that.adminsOnly,_that.addingRestricted,_that.approvalRequired,_that.disappearsAfter,_that.suspended);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? name,  String? description,  GroupKind kind,  String? community,  String? creator,  DateTime? created,  List<GroupMember> members,  int memberCount,  bool infoLocked,  bool adminsOnly,  bool addingRestricted,  bool approvalRequired,  int? disappearsAfter,  bool suspended)  $default,) {final _that = this;
switch (_that) {
case _Group():
return $default(_that.id,_that.name,_that.description,_that.kind,_that.community,_that.creator,_that.created,_that.members,_that.memberCount,_that.infoLocked,_that.adminsOnly,_that.addingRestricted,_that.approvalRequired,_that.disappearsAfter,_that.suspended);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? name,  String? description,  GroupKind kind,  String? community,  String? creator,  DateTime? created,  List<GroupMember> members,  int memberCount,  bool infoLocked,  bool adminsOnly,  bool addingRestricted,  bool approvalRequired,  int? disappearsAfter,  bool suspended)?  $default,) {final _that = this;
switch (_that) {
case _Group() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.kind,_that.community,_that.creator,_that.created,_that.members,_that.memberCount,_that.infoLocked,_that.adminsOnly,_that.addingRestricted,_that.approvalRequired,_that.disappearsAfter,_that.suspended);case _:
  return null;

}
}

}

/// @nodoc


class _Group implements Group {
  const _Group({required this.id, this.name, this.description, required this.kind, this.community, this.creator, this.created, required final  List<GroupMember> members, required this.memberCount, required this.infoLocked, required this.adminsOnly, required this.addingRestricted, required this.approvalRequired, this.disappearsAfter, required this.suspended}): _members = members;
  

@override final  String id;
@override final  String? name;
@override final  String? description;
@override final  GroupKind kind;
/// The community it belongs to.
@override final  String? community;
@override final  String? creator;
@override final  DateTime? created;
 final  List<GroupMember> _members;
@override List<GroupMember> get members {
  if (_members is EqualUnmodifiableListView) return _members;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_members);
}

@override final  int memberCount;
/// Only admins may change the name, picture and description.
@override final  bool infoLocked;
/// Only admins may send messages.
@override final  bool adminsOnly;
/// Only admins may add members.
@override final  bool addingRestricted;
/// Admins must approve new members.
@override final  bool approvalRequired;
/// Seconds until messages disappear.
@override final  int? disappearsAfter;
@override final  bool suspended;

/// Create a copy of Group
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupCopyWith<_Group> get copyWith => __$GroupCopyWithImpl<_Group>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Group&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.community, community) || other.community == community)&&(identical(other.creator, creator) || other.creator == creator)&&(identical(other.created, created) || other.created == created)&&const DeepCollectionEquality().equals(other._members, _members)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.infoLocked, infoLocked) || other.infoLocked == infoLocked)&&(identical(other.adminsOnly, adminsOnly) || other.adminsOnly == adminsOnly)&&(identical(other.addingRestricted, addingRestricted) || other.addingRestricted == addingRestricted)&&(identical(other.approvalRequired, approvalRequired) || other.approvalRequired == approvalRequired)&&(identical(other.disappearsAfter, disappearsAfter) || other.disappearsAfter == disappearsAfter)&&(identical(other.suspended, suspended) || other.suspended == suspended));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,kind,community,creator,created,const DeepCollectionEquality().hash(_members),memberCount,infoLocked,adminsOnly,addingRestricted,approvalRequired,disappearsAfter,suspended);

@override
String toString() {
  return 'Group(id: $id, name: $name, description: $description, kind: $kind, community: $community, creator: $creator, created: $created, members: $members, memberCount: $memberCount, infoLocked: $infoLocked, adminsOnly: $adminsOnly, addingRestricted: $addingRestricted, approvalRequired: $approvalRequired, disappearsAfter: $disappearsAfter, suspended: $suspended)';
}


}

/// @nodoc
abstract mixin class _$GroupCopyWith<$Res> implements $GroupCopyWith<$Res> {
  factory _$GroupCopyWith(_Group value, $Res Function(_Group) _then) = __$GroupCopyWithImpl;
@override @useResult
$Res call({
 String id, String? name, String? description, GroupKind kind, String? community, String? creator, DateTime? created, List<GroupMember> members, int memberCount, bool infoLocked, bool adminsOnly, bool addingRestricted, bool approvalRequired, int? disappearsAfter, bool suspended
});




}
/// @nodoc
class __$GroupCopyWithImpl<$Res>
    implements _$GroupCopyWith<$Res> {
  __$GroupCopyWithImpl(this._self, this._then);

  final _Group _self;
  final $Res Function(_Group) _then;

/// Create a copy of Group
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? description = freezed,Object? kind = null,Object? community = freezed,Object? creator = freezed,Object? created = freezed,Object? members = null,Object? memberCount = null,Object? infoLocked = null,Object? adminsOnly = null,Object? addingRestricted = null,Object? approvalRequired = null,Object? disappearsAfter = freezed,Object? suspended = null,}) {
  return _then(_Group(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GroupKind,community: freezed == community ? _self.community : community // ignore: cast_nullable_to_non_nullable
as String?,creator: freezed == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as String?,created: freezed == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as DateTime?,members: null == members ? _self._members : members // ignore: cast_nullable_to_non_nullable
as List<GroupMember>,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,infoLocked: null == infoLocked ? _self.infoLocked : infoLocked // ignore: cast_nullable_to_non_nullable
as bool,adminsOnly: null == adminsOnly ? _self.adminsOnly : adminsOnly // ignore: cast_nullable_to_non_nullable
as bool,addingRestricted: null == addingRestricted ? _self.addingRestricted : addingRestricted // ignore: cast_nullable_to_non_nullable
as bool,approvalRequired: null == approvalRequired ? _self.approvalRequired : approvalRequired // ignore: cast_nullable_to_non_nullable
as bool,disappearsAfter: freezed == disappearsAfter ? _self.disappearsAfter : disappearsAfter // ignore: cast_nullable_to_non_nullable
as int?,suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$GroupMember {

 String get id;/// The phone number, if WhatsApp shows it to you.
 String? get phone;/// The private id.
 String? get lid; String? get username; GroupRole get role;
/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupMemberCopyWith<GroupMember> get copyWith => _$GroupMemberCopyWithImpl<GroupMember>(this as GroupMember, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupMember&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.lid, lid) || other.lid == lid)&&(identical(other.username, username) || other.username == username)&&(identical(other.role, role) || other.role == role));
}


@override
int get hashCode => Object.hash(runtimeType,id,phone,lid,username,role);

@override
String toString() {
  return 'GroupMember(id: $id, phone: $phone, lid: $lid, username: $username, role: $role)';
}


}

/// @nodoc
abstract mixin class $GroupMemberCopyWith<$Res>  {
  factory $GroupMemberCopyWith(GroupMember value, $Res Function(GroupMember) _then) = _$GroupMemberCopyWithImpl;
@useResult
$Res call({
 String id, String? phone, String? lid, String? username, GroupRole role
});




}
/// @nodoc
class _$GroupMemberCopyWithImpl<$Res>
    implements $GroupMemberCopyWith<$Res> {
  _$GroupMemberCopyWithImpl(this._self, this._then);

  final GroupMember _self;
  final $Res Function(GroupMember) _then;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? phone = freezed,Object? lid = freezed,Object? username = freezed,Object? role = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,lid: freezed == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as GroupRole,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupMember].
extension GroupMemberPatterns on GroupMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupMember value)  $default,){
final _that = this;
switch (_that) {
case _GroupMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupMember value)?  $default,){
final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? phone,  String? lid,  String? username,  GroupRole role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
return $default(_that.id,_that.phone,_that.lid,_that.username,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? phone,  String? lid,  String? username,  GroupRole role)  $default,) {final _that = this;
switch (_that) {
case _GroupMember():
return $default(_that.id,_that.phone,_that.lid,_that.username,_that.role);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? phone,  String? lid,  String? username,  GroupRole role)?  $default,) {final _that = this;
switch (_that) {
case _GroupMember() when $default != null:
return $default(_that.id,_that.phone,_that.lid,_that.username,_that.role);case _:
  return null;

}
}

}

/// @nodoc


class _GroupMember implements GroupMember {
  const _GroupMember({required this.id, this.phone, this.lid, this.username, required this.role});
  

@override final  String id;
/// The phone number, if WhatsApp shows it to you.
@override final  String? phone;
/// The private id.
@override final  String? lid;
@override final  String? username;
@override final  GroupRole role;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupMemberCopyWith<_GroupMember> get copyWith => __$GroupMemberCopyWithImpl<_GroupMember>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupMember&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.lid, lid) || other.lid == lid)&&(identical(other.username, username) || other.username == username)&&(identical(other.role, role) || other.role == role));
}


@override
int get hashCode => Object.hash(runtimeType,id,phone,lid,username,role);

@override
String toString() {
  return 'GroupMember(id: $id, phone: $phone, lid: $lid, username: $username, role: $role)';
}


}

/// @nodoc
abstract mixin class _$GroupMemberCopyWith<$Res> implements $GroupMemberCopyWith<$Res> {
  factory _$GroupMemberCopyWith(_GroupMember value, $Res Function(_GroupMember) _then) = __$GroupMemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String? phone, String? lid, String? username, GroupRole role
});




}
/// @nodoc
class __$GroupMemberCopyWithImpl<$Res>
    implements _$GroupMemberCopyWith<$Res> {
  __$GroupMemberCopyWithImpl(this._self, this._then);

  final _GroupMember _self;
  final $Res Function(_GroupMember) _then;

/// Create a copy of GroupMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? phone = freezed,Object? lid = freezed,Object? username = freezed,Object? role = null,}) {
  return _then(_GroupMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,lid: freezed == lid ? _self.lid : lid // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as GroupRole,
  ));
}


}

/// @nodoc
mixin _$GroupSummary {

 String get id; String? get name; GroupKind get kind;/// The community it belongs to.
 String? get community; int? get memberCount;
/// Create a copy of GroupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupSummaryCopyWith<GroupSummary> get copyWith => _$GroupSummaryCopyWithImpl<GroupSummary>(this as GroupSummary, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.community, community) || other.community == community)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,kind,community,memberCount);

@override
String toString() {
  return 'GroupSummary(id: $id, name: $name, kind: $kind, community: $community, memberCount: $memberCount)';
}


}

/// @nodoc
abstract mixin class $GroupSummaryCopyWith<$Res>  {
  factory $GroupSummaryCopyWith(GroupSummary value, $Res Function(GroupSummary) _then) = _$GroupSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String? name, GroupKind kind, String? community, int? memberCount
});




}
/// @nodoc
class _$GroupSummaryCopyWithImpl<$Res>
    implements $GroupSummaryCopyWith<$Res> {
  _$GroupSummaryCopyWithImpl(this._self, this._then);

  final GroupSummary _self;
  final $Res Function(GroupSummary) _then;

/// Create a copy of GroupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? kind = null,Object? community = freezed,Object? memberCount = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GroupKind,community: freezed == community ? _self.community : community // ignore: cast_nullable_to_non_nullable
as String?,memberCount: freezed == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupSummary].
extension GroupSummaryPatterns on GroupSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupSummary value)  $default,){
final _that = this;
switch (_that) {
case _GroupSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupSummary value)?  $default,){
final _that = this;
switch (_that) {
case _GroupSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? name,  GroupKind kind,  String? community,  int? memberCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupSummary() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.community,_that.memberCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? name,  GroupKind kind,  String? community,  int? memberCount)  $default,) {final _that = this;
switch (_that) {
case _GroupSummary():
return $default(_that.id,_that.name,_that.kind,_that.community,_that.memberCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? name,  GroupKind kind,  String? community,  int? memberCount)?  $default,) {final _that = this;
switch (_that) {
case _GroupSummary() when $default != null:
return $default(_that.id,_that.name,_that.kind,_that.community,_that.memberCount);case _:
  return null;

}
}

}

/// @nodoc


class _GroupSummary implements GroupSummary {
  const _GroupSummary({required this.id, this.name, required this.kind, this.community, this.memberCount});
  

@override final  String id;
@override final  String? name;
@override final  GroupKind kind;
/// The community it belongs to.
@override final  String? community;
@override final  int? memberCount;

/// Create a copy of GroupSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupSummaryCopyWith<_GroupSummary> get copyWith => __$GroupSummaryCopyWithImpl<_GroupSummary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.community, community) || other.community == community)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,kind,community,memberCount);

@override
String toString() {
  return 'GroupSummary(id: $id, name: $name, kind: $kind, community: $community, memberCount: $memberCount)';
}


}

/// @nodoc
abstract mixin class _$GroupSummaryCopyWith<$Res> implements $GroupSummaryCopyWith<$Res> {
  factory _$GroupSummaryCopyWith(_GroupSummary value, $Res Function(_GroupSummary) _then) = __$GroupSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String? name, GroupKind kind, String? community, int? memberCount
});




}
/// @nodoc
class __$GroupSummaryCopyWithImpl<$Res>
    implements _$GroupSummaryCopyWith<$Res> {
  __$GroupSummaryCopyWithImpl(this._self, this._then);

  final _GroupSummary _self;
  final $Res Function(_GroupSummary) _then;

/// Create a copy of GroupSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? kind = null,Object? community = freezed,Object? memberCount = freezed,}) {
  return _then(_GroupSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GroupKind,community: freezed == community ? _self.community : community // ignore: cast_nullable_to_non_nullable
as String?,memberCount: freezed == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$JoinRequest {

 String get id; DateTime? get asked;
/// Create a copy of JoinRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinRequestCopyWith<JoinRequest> get copyWith => _$JoinRequestCopyWithImpl<JoinRequest>(this as JoinRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.asked, asked) || other.asked == asked));
}


@override
int get hashCode => Object.hash(runtimeType,id,asked);

@override
String toString() {
  return 'JoinRequest(id: $id, asked: $asked)';
}


}

/// @nodoc
abstract mixin class $JoinRequestCopyWith<$Res>  {
  factory $JoinRequestCopyWith(JoinRequest value, $Res Function(JoinRequest) _then) = _$JoinRequestCopyWithImpl;
@useResult
$Res call({
 String id, DateTime? asked
});




}
/// @nodoc
class _$JoinRequestCopyWithImpl<$Res>
    implements $JoinRequestCopyWith<$Res> {
  _$JoinRequestCopyWithImpl(this._self, this._then);

  final JoinRequest _self;
  final $Res Function(JoinRequest) _then;

/// Create a copy of JoinRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? asked = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,asked: freezed == asked ? _self.asked : asked // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinRequest].
extension JoinRequestPatterns on JoinRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinRequest value)  $default,){
final _that = this;
switch (_that) {
case _JoinRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinRequest value)?  $default,){
final _that = this;
switch (_that) {
case _JoinRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime? asked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinRequest() when $default != null:
return $default(_that.id,_that.asked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime? asked)  $default,) {final _that = this;
switch (_that) {
case _JoinRequest():
return $default(_that.id,_that.asked);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime? asked)?  $default,) {final _that = this;
switch (_that) {
case _JoinRequest() when $default != null:
return $default(_that.id,_that.asked);case _:
  return null;

}
}

}

/// @nodoc


class _JoinRequest implements JoinRequest {
  const _JoinRequest({required this.id, this.asked});
  

@override final  String id;
@override final  DateTime? asked;

/// Create a copy of JoinRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinRequestCopyWith<_JoinRequest> get copyWith => __$JoinRequestCopyWithImpl<_JoinRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.asked, asked) || other.asked == asked));
}


@override
int get hashCode => Object.hash(runtimeType,id,asked);

@override
String toString() {
  return 'JoinRequest(id: $id, asked: $asked)';
}


}

/// @nodoc
abstract mixin class _$JoinRequestCopyWith<$Res> implements $JoinRequestCopyWith<$Res> {
  factory _$JoinRequestCopyWith(_JoinRequest value, $Res Function(_JoinRequest) _then) = __$JoinRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime? asked
});




}
/// @nodoc
class __$JoinRequestCopyWithImpl<$Res>
    implements _$JoinRequestCopyWith<$Res> {
  __$JoinRequestCopyWithImpl(this._self, this._then);

  final _JoinRequest _self;
  final $Res Function(_JoinRequest) _then;

/// Create a copy of JoinRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? asked = freezed,}) {
  return _then(_JoinRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,asked: freezed == asked ? _self.asked : asked // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$Joined {

 String get group;/// An admin has to approve you first.
 bool get pending;
/// Create a copy of Joined
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinedCopyWith<Joined> get copyWith => _$JoinedCopyWithImpl<Joined>(this as Joined, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Joined&&(identical(other.group, group) || other.group == group)&&(identical(other.pending, pending) || other.pending == pending));
}


@override
int get hashCode => Object.hash(runtimeType,group,pending);

@override
String toString() {
  return 'Joined(group: $group, pending: $pending)';
}


}

/// @nodoc
abstract mixin class $JoinedCopyWith<$Res>  {
  factory $JoinedCopyWith(Joined value, $Res Function(Joined) _then) = _$JoinedCopyWithImpl;
@useResult
$Res call({
 String group, bool pending
});




}
/// @nodoc
class _$JoinedCopyWithImpl<$Res>
    implements $JoinedCopyWith<$Res> {
  _$JoinedCopyWithImpl(this._self, this._then);

  final Joined _self;
  final $Res Function(Joined) _then;

/// Create a copy of Joined
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group = null,Object? pending = null,}) {
  return _then(_self.copyWith(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Joined].
extension JoinedPatterns on Joined {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Joined value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Joined() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Joined value)  $default,){
final _that = this;
switch (_that) {
case _Joined():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Joined value)?  $default,){
final _that = this;
switch (_that) {
case _Joined() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String group,  bool pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Joined() when $default != null:
return $default(_that.group,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String group,  bool pending)  $default,) {final _that = this;
switch (_that) {
case _Joined():
return $default(_that.group,_that.pending);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String group,  bool pending)?  $default,) {final _that = this;
switch (_that) {
case _Joined() when $default != null:
return $default(_that.group,_that.pending);case _:
  return null;

}
}

}

/// @nodoc


class _Joined implements Joined {
  const _Joined({required this.group, required this.pending});
  

@override final  String group;
/// An admin has to approve you first.
@override final  bool pending;

/// Create a copy of Joined
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinedCopyWith<_Joined> get copyWith => __$JoinedCopyWithImpl<_Joined>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Joined&&(identical(other.group, group) || other.group == group)&&(identical(other.pending, pending) || other.pending == pending));
}


@override
int get hashCode => Object.hash(runtimeType,group,pending);

@override
String toString() {
  return 'Joined(group: $group, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$JoinedCopyWith<$Res> implements $JoinedCopyWith<$Res> {
  factory _$JoinedCopyWith(_Joined value, $Res Function(_Joined) _then) = __$JoinedCopyWithImpl;
@override @useResult
$Res call({
 String group, bool pending
});




}
/// @nodoc
class __$JoinedCopyWithImpl<$Res>
    implements _$JoinedCopyWith<$Res> {
  __$JoinedCopyWithImpl(this._self, this._then);

  final _Joined _self;
  final $Res Function(_Joined) _then;

/// Create a copy of Joined
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group = null,Object? pending = null,}) {
  return _then(_Joined(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$MemberResult {

 String get id;/// Null when it worked. 403 means that the person's privacy settings only allow an
/// invitation: send them [Outgoing.groupInvite] with the `inviteCode`. 409 means they are
/// already in the group.
 int? get error; String? get inviteCode; DateTime? get inviteExpires;
/// Create a copy of MemberResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberResultCopyWith<MemberResult> get copyWith => _$MemberResultCopyWithImpl<MemberResult>(this as MemberResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberResult&&(identical(other.id, id) || other.id == id)&&(identical(other.error, error) || other.error == error)&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode)&&(identical(other.inviteExpires, inviteExpires) || other.inviteExpires == inviteExpires));
}


@override
int get hashCode => Object.hash(runtimeType,id,error,inviteCode,inviteExpires);

@override
String toString() {
  return 'MemberResult(id: $id, error: $error, inviteCode: $inviteCode, inviteExpires: $inviteExpires)';
}


}

/// @nodoc
abstract mixin class $MemberResultCopyWith<$Res>  {
  factory $MemberResultCopyWith(MemberResult value, $Res Function(MemberResult) _then) = _$MemberResultCopyWithImpl;
@useResult
$Res call({
 String id, int? error, String? inviteCode, DateTime? inviteExpires
});




}
/// @nodoc
class _$MemberResultCopyWithImpl<$Res>
    implements $MemberResultCopyWith<$Res> {
  _$MemberResultCopyWithImpl(this._self, this._then);

  final MemberResult _self;
  final $Res Function(MemberResult) _then;

/// Create a copy of MemberResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? error = freezed,Object? inviteCode = freezed,Object? inviteExpires = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as int?,inviteCode: freezed == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String?,inviteExpires: freezed == inviteExpires ? _self.inviteExpires : inviteExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberResult].
extension MemberResultPatterns on MemberResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberResult value)  $default,){
final _that = this;
switch (_that) {
case _MemberResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberResult value)?  $default,){
final _that = this;
switch (_that) {
case _MemberResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int? error,  String? inviteCode,  DateTime? inviteExpires)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberResult() when $default != null:
return $default(_that.id,_that.error,_that.inviteCode,_that.inviteExpires);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int? error,  String? inviteCode,  DateTime? inviteExpires)  $default,) {final _that = this;
switch (_that) {
case _MemberResult():
return $default(_that.id,_that.error,_that.inviteCode,_that.inviteExpires);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int? error,  String? inviteCode,  DateTime? inviteExpires)?  $default,) {final _that = this;
switch (_that) {
case _MemberResult() when $default != null:
return $default(_that.id,_that.error,_that.inviteCode,_that.inviteExpires);case _:
  return null;

}
}

}

/// @nodoc


class _MemberResult implements MemberResult {
  const _MemberResult({required this.id, this.error, this.inviteCode, this.inviteExpires});
  

@override final  String id;
/// Null when it worked. 403 means that the person's privacy settings only allow an
/// invitation: send them [Outgoing.groupInvite] with the `inviteCode`. 409 means they are
/// already in the group.
@override final  int? error;
@override final  String? inviteCode;
@override final  DateTime? inviteExpires;

/// Create a copy of MemberResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberResultCopyWith<_MemberResult> get copyWith => __$MemberResultCopyWithImpl<_MemberResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberResult&&(identical(other.id, id) || other.id == id)&&(identical(other.error, error) || other.error == error)&&(identical(other.inviteCode, inviteCode) || other.inviteCode == inviteCode)&&(identical(other.inviteExpires, inviteExpires) || other.inviteExpires == inviteExpires));
}


@override
int get hashCode => Object.hash(runtimeType,id,error,inviteCode,inviteExpires);

@override
String toString() {
  return 'MemberResult(id: $id, error: $error, inviteCode: $inviteCode, inviteExpires: $inviteExpires)';
}


}

/// @nodoc
abstract mixin class _$MemberResultCopyWith<$Res> implements $MemberResultCopyWith<$Res> {
  factory _$MemberResultCopyWith(_MemberResult value, $Res Function(_MemberResult) _then) = __$MemberResultCopyWithImpl;
@override @useResult
$Res call({
 String id, int? error, String? inviteCode, DateTime? inviteExpires
});




}
/// @nodoc
class __$MemberResultCopyWithImpl<$Res>
    implements _$MemberResultCopyWith<$Res> {
  __$MemberResultCopyWithImpl(this._self, this._then);

  final _MemberResult _self;
  final $Res Function(_MemberResult) _then;

/// Create a copy of MemberResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? error = freezed,Object? inviteCode = freezed,Object? inviteExpires = freezed,}) {
  return _then(_MemberResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as int?,inviteCode: freezed == inviteCode ? _self.inviteCode : inviteCode // ignore: cast_nullable_to_non_nullable
as String?,inviteExpires: freezed == inviteExpires ? _self.inviteExpires : inviteExpires // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$ReportedMessage {

 String get messageId; List<String> get reporters;
/// Create a copy of ReportedMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportedMessageCopyWith<ReportedMessage> get copyWith => _$ReportedMessageCopyWithImpl<ReportedMessage>(this as ReportedMessage, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportedMessage&&(identical(other.messageId, messageId) || other.messageId == messageId)&&const DeepCollectionEquality().equals(other.reporters, reporters));
}


@override
int get hashCode => Object.hash(runtimeType,messageId,const DeepCollectionEquality().hash(reporters));

@override
String toString() {
  return 'ReportedMessage(messageId: $messageId, reporters: $reporters)';
}


}

/// @nodoc
abstract mixin class $ReportedMessageCopyWith<$Res>  {
  factory $ReportedMessageCopyWith(ReportedMessage value, $Res Function(ReportedMessage) _then) = _$ReportedMessageCopyWithImpl;
@useResult
$Res call({
 String messageId, List<String> reporters
});




}
/// @nodoc
class _$ReportedMessageCopyWithImpl<$Res>
    implements $ReportedMessageCopyWith<$Res> {
  _$ReportedMessageCopyWithImpl(this._self, this._then);

  final ReportedMessage _self;
  final $Res Function(ReportedMessage) _then;

/// Create a copy of ReportedMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messageId = null,Object? reporters = null,}) {
  return _then(_self.copyWith(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,reporters: null == reporters ? _self.reporters : reporters // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportedMessage].
extension ReportedMessagePatterns on ReportedMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportedMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportedMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportedMessage value)  $default,){
final _that = this;
switch (_that) {
case _ReportedMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportedMessage value)?  $default,){
final _that = this;
switch (_that) {
case _ReportedMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String messageId,  List<String> reporters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportedMessage() when $default != null:
return $default(_that.messageId,_that.reporters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String messageId,  List<String> reporters)  $default,) {final _that = this;
switch (_that) {
case _ReportedMessage():
return $default(_that.messageId,_that.reporters);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String messageId,  List<String> reporters)?  $default,) {final _that = this;
switch (_that) {
case _ReportedMessage() when $default != null:
return $default(_that.messageId,_that.reporters);case _:
  return null;

}
}

}

/// @nodoc


class _ReportedMessage implements ReportedMessage {
  const _ReportedMessage({required this.messageId, required final  List<String> reporters}): _reporters = reporters;
  

@override final  String messageId;
 final  List<String> _reporters;
@override List<String> get reporters {
  if (_reporters is EqualUnmodifiableListView) return _reporters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reporters);
}


/// Create a copy of ReportedMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportedMessageCopyWith<_ReportedMessage> get copyWith => __$ReportedMessageCopyWithImpl<_ReportedMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportedMessage&&(identical(other.messageId, messageId) || other.messageId == messageId)&&const DeepCollectionEquality().equals(other._reporters, _reporters));
}


@override
int get hashCode => Object.hash(runtimeType,messageId,const DeepCollectionEquality().hash(_reporters));

@override
String toString() {
  return 'ReportedMessage(messageId: $messageId, reporters: $reporters)';
}


}

/// @nodoc
abstract mixin class _$ReportedMessageCopyWith<$Res> implements $ReportedMessageCopyWith<$Res> {
  factory _$ReportedMessageCopyWith(_ReportedMessage value, $Res Function(_ReportedMessage) _then) = __$ReportedMessageCopyWithImpl;
@override @useResult
$Res call({
 String messageId, List<String> reporters
});




}
/// @nodoc
class __$ReportedMessageCopyWithImpl<$Res>
    implements _$ReportedMessageCopyWith<$Res> {
  __$ReportedMessageCopyWithImpl(this._self, this._then);

  final _ReportedMessage _self;
  final $Res Function(_ReportedMessage) _then;

/// Create a copy of ReportedMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messageId = null,Object? reporters = null,}) {
  return _then(_ReportedMessage(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,reporters: null == reporters ? _self._reporters : reporters // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
