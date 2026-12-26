// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'messages.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MediaSource {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaSource);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MediaSource()';
}


}

/// @nodoc
class $MediaSourceCopyWith<$Res>  {
$MediaSourceCopyWith(MediaSource _, $Res Function(MediaSource) __);
}


/// Adds pattern-matching-related methods to [MediaSource].
extension MediaSourcePatterns on MediaSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MediaSource_Bytes value)?  bytes,TResult Function( MediaSource_File value)?  file,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MediaSource_Bytes() when bytes != null:
return bytes(_that);case MediaSource_File() when file != null:
return file(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MediaSource_Bytes value)  bytes,required TResult Function( MediaSource_File value)  file,}){
final _that = this;
switch (_that) {
case MediaSource_Bytes():
return bytes(_that);case MediaSource_File():
return file(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MediaSource_Bytes value)?  bytes,TResult? Function( MediaSource_File value)?  file,}){
final _that = this;
switch (_that) {
case MediaSource_Bytes() when bytes != null:
return bytes(_that);case MediaSource_File() when file != null:
return file(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Uint8List bytes)?  bytes,TResult Function( String path)?  file,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MediaSource_Bytes() when bytes != null:
return bytes(_that.bytes);case MediaSource_File() when file != null:
return file(_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Uint8List bytes)  bytes,required TResult Function( String path)  file,}) {final _that = this;
switch (_that) {
case MediaSource_Bytes():
return bytes(_that.bytes);case MediaSource_File():
return file(_that.path);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Uint8List bytes)?  bytes,TResult? Function( String path)?  file,}) {final _that = this;
switch (_that) {
case MediaSource_Bytes() when bytes != null:
return bytes(_that.bytes);case MediaSource_File() when file != null:
return file(_that.path);case _:
  return null;

}
}

}

/// @nodoc


class MediaSource_Bytes extends MediaSource {
  const MediaSource_Bytes({required this.bytes}): super._();
  

 final  Uint8List bytes;

/// Create a copy of MediaSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaSource_BytesCopyWith<MediaSource_Bytes> get copyWith => _$MediaSource_BytesCopyWithImpl<MediaSource_Bytes>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaSource_Bytes&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bytes));

@override
String toString() {
  return 'MediaSource.bytes(bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $MediaSource_BytesCopyWith<$Res> implements $MediaSourceCopyWith<$Res> {
  factory $MediaSource_BytesCopyWith(MediaSource_Bytes value, $Res Function(MediaSource_Bytes) _then) = _$MediaSource_BytesCopyWithImpl;
@useResult
$Res call({
 Uint8List bytes
});




}
/// @nodoc
class _$MediaSource_BytesCopyWithImpl<$Res>
    implements $MediaSource_BytesCopyWith<$Res> {
  _$MediaSource_BytesCopyWithImpl(this._self, this._then);

  final MediaSource_Bytes _self;
  final $Res Function(MediaSource_Bytes) _then;

/// Create a copy of MediaSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bytes = null,}) {
  return _then(MediaSource_Bytes(
bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class MediaSource_File extends MediaSource {
  const MediaSource_File({required this.path}): super._();
  

 final  String path;

/// Create a copy of MediaSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaSource_FileCopyWith<MediaSource_File> get copyWith => _$MediaSource_FileCopyWithImpl<MediaSource_File>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaSource_File&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode => Object.hash(runtimeType,path);

@override
String toString() {
  return 'MediaSource.file(path: $path)';
}


}

/// @nodoc
abstract mixin class $MediaSource_FileCopyWith<$Res> implements $MediaSourceCopyWith<$Res> {
  factory $MediaSource_FileCopyWith(MediaSource_File value, $Res Function(MediaSource_File) _then) = _$MediaSource_FileCopyWithImpl;
@useResult
$Res call({
 String path
});




}
/// @nodoc
class _$MediaSource_FileCopyWithImpl<$Res>
    implements $MediaSource_FileCopyWith<$Res> {
  _$MediaSource_FileCopyWithImpl(this._self, this._then);

  final MediaSource_File _self;
  final $Res Function(MediaSource_File) _then;

/// Create a copy of MediaSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,}) {
  return _then(MediaSource_File(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Outgoing {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Outgoing()';
}


}

/// @nodoc
class $OutgoingCopyWith<$Res>  {
$OutgoingCopyWith(Outgoing _, $Res Function(Outgoing) __);
}


/// Adds pattern-matching-related methods to [Outgoing].
extension OutgoingPatterns on Outgoing {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Outgoing_Text value)?  text,TResult Function( Outgoing_Image value)?  image,TResult Function( Outgoing_Video value)?  video,TResult Function( Outgoing_Voice value)?  voice,TResult Function( Outgoing_Audio value)?  audio,TResult Function( Outgoing_Document value)?  document,TResult Function( Outgoing_Sticker value)?  sticker,TResult Function( Outgoing_Location value)?  location,TResult Function( Outgoing_Contacts value)?  contacts,TResult Function( Outgoing_GroupInvite value)?  groupInvite,TResult Function( Outgoing_Proto value)?  proto,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Outgoing_Text() when text != null:
return text(_that);case Outgoing_Image() when image != null:
return image(_that);case Outgoing_Video() when video != null:
return video(_that);case Outgoing_Voice() when voice != null:
return voice(_that);case Outgoing_Audio() when audio != null:
return audio(_that);case Outgoing_Document() when document != null:
return document(_that);case Outgoing_Sticker() when sticker != null:
return sticker(_that);case Outgoing_Location() when location != null:
return location(_that);case Outgoing_Contacts() when contacts != null:
return contacts(_that);case Outgoing_GroupInvite() when groupInvite != null:
return groupInvite(_that);case Outgoing_Proto() when proto != null:
return proto(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Outgoing_Text value)  text,required TResult Function( Outgoing_Image value)  image,required TResult Function( Outgoing_Video value)  video,required TResult Function( Outgoing_Voice value)  voice,required TResult Function( Outgoing_Audio value)  audio,required TResult Function( Outgoing_Document value)  document,required TResult Function( Outgoing_Sticker value)  sticker,required TResult Function( Outgoing_Location value)  location,required TResult Function( Outgoing_Contacts value)  contacts,required TResult Function( Outgoing_GroupInvite value)  groupInvite,required TResult Function( Outgoing_Proto value)  proto,}){
final _that = this;
switch (_that) {
case Outgoing_Text():
return text(_that);case Outgoing_Image():
return image(_that);case Outgoing_Video():
return video(_that);case Outgoing_Voice():
return voice(_that);case Outgoing_Audio():
return audio(_that);case Outgoing_Document():
return document(_that);case Outgoing_Sticker():
return sticker(_that);case Outgoing_Location():
return location(_that);case Outgoing_Contacts():
return contacts(_that);case Outgoing_GroupInvite():
return groupInvite(_that);case Outgoing_Proto():
return proto(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Outgoing_Text value)?  text,TResult? Function( Outgoing_Image value)?  image,TResult? Function( Outgoing_Video value)?  video,TResult? Function( Outgoing_Voice value)?  voice,TResult? Function( Outgoing_Audio value)?  audio,TResult? Function( Outgoing_Document value)?  document,TResult? Function( Outgoing_Sticker value)?  sticker,TResult? Function( Outgoing_Location value)?  location,TResult? Function( Outgoing_Contacts value)?  contacts,TResult? Function( Outgoing_GroupInvite value)?  groupInvite,TResult? Function( Outgoing_Proto value)?  proto,}){
final _that = this;
switch (_that) {
case Outgoing_Text() when text != null:
return text(_that);case Outgoing_Image() when image != null:
return image(_that);case Outgoing_Video() when video != null:
return video(_that);case Outgoing_Voice() when voice != null:
return voice(_that);case Outgoing_Audio() when audio != null:
return audio(_that);case Outgoing_Document() when document != null:
return document(_that);case Outgoing_Sticker() when sticker != null:
return sticker(_that);case Outgoing_Location() when location != null:
return location(_that);case Outgoing_Contacts() when contacts != null:
return contacts(_that);case Outgoing_GroupInvite() when groupInvite != null:
return groupInvite(_that);case Outgoing_Proto() when proto != null:
return proto(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String text,  LinkPreview? preview)?  text,TResult Function( MediaSource source,  String? caption,  String? mimetype,  Uint8List? thumbnail)?  image,TResult Function( MediaSource source,  String? caption,  String? mimetype,  Uint8List? thumbnail,  int? seconds,  int? width,  int? height,  bool gif,  bool round)?  video,TResult Function( Int16List samples)?  voice,TResult Function( MediaSource source,  String? mimetype,  int? seconds,  bool voice,  Uint8List? waveform)?  audio,TResult Function( MediaSource source,  String fileName,  String? mimetype,  String? caption,  String? title,  int? pageCount,  Uint8List? thumbnail)?  document,TResult Function( MediaSource source,  bool? animated)?  sticker,TResult Function( Location location)?  location,TResult Function( List<ContactCard> contacts)?  contacts,TResult Function( String group,  String code,  String name,  String? caption,  DateTime? expires,  Uint8List? thumbnail)?  groupInvite,TResult Function( Uint8List bytes)?  proto,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Outgoing_Text() when text != null:
return text(_that.text,_that.preview);case Outgoing_Image() when image != null:
return image(_that.source,_that.caption,_that.mimetype,_that.thumbnail);case Outgoing_Video() when video != null:
return video(_that.source,_that.caption,_that.mimetype,_that.thumbnail,_that.seconds,_that.width,_that.height,_that.gif,_that.round);case Outgoing_Voice() when voice != null:
return voice(_that.samples);case Outgoing_Audio() when audio != null:
return audio(_that.source,_that.mimetype,_that.seconds,_that.voice,_that.waveform);case Outgoing_Document() when document != null:
return document(_that.source,_that.fileName,_that.mimetype,_that.caption,_that.title,_that.pageCount,_that.thumbnail);case Outgoing_Sticker() when sticker != null:
return sticker(_that.source,_that.animated);case Outgoing_Location() when location != null:
return location(_that.location);case Outgoing_Contacts() when contacts != null:
return contacts(_that.contacts);case Outgoing_GroupInvite() when groupInvite != null:
return groupInvite(_that.group,_that.code,_that.name,_that.caption,_that.expires,_that.thumbnail);case Outgoing_Proto() when proto != null:
return proto(_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String text,  LinkPreview? preview)  text,required TResult Function( MediaSource source,  String? caption,  String? mimetype,  Uint8List? thumbnail)  image,required TResult Function( MediaSource source,  String? caption,  String? mimetype,  Uint8List? thumbnail,  int? seconds,  int? width,  int? height,  bool gif,  bool round)  video,required TResult Function( Int16List samples)  voice,required TResult Function( MediaSource source,  String? mimetype,  int? seconds,  bool voice,  Uint8List? waveform)  audio,required TResult Function( MediaSource source,  String fileName,  String? mimetype,  String? caption,  String? title,  int? pageCount,  Uint8List? thumbnail)  document,required TResult Function( MediaSource source,  bool? animated)  sticker,required TResult Function( Location location)  location,required TResult Function( List<ContactCard> contacts)  contacts,required TResult Function( String group,  String code,  String name,  String? caption,  DateTime? expires,  Uint8List? thumbnail)  groupInvite,required TResult Function( Uint8List bytes)  proto,}) {final _that = this;
switch (_that) {
case Outgoing_Text():
return text(_that.text,_that.preview);case Outgoing_Image():
return image(_that.source,_that.caption,_that.mimetype,_that.thumbnail);case Outgoing_Video():
return video(_that.source,_that.caption,_that.mimetype,_that.thumbnail,_that.seconds,_that.width,_that.height,_that.gif,_that.round);case Outgoing_Voice():
return voice(_that.samples);case Outgoing_Audio():
return audio(_that.source,_that.mimetype,_that.seconds,_that.voice,_that.waveform);case Outgoing_Document():
return document(_that.source,_that.fileName,_that.mimetype,_that.caption,_that.title,_that.pageCount,_that.thumbnail);case Outgoing_Sticker():
return sticker(_that.source,_that.animated);case Outgoing_Location():
return location(_that.location);case Outgoing_Contacts():
return contacts(_that.contacts);case Outgoing_GroupInvite():
return groupInvite(_that.group,_that.code,_that.name,_that.caption,_that.expires,_that.thumbnail);case Outgoing_Proto():
return proto(_that.bytes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String text,  LinkPreview? preview)?  text,TResult? Function( MediaSource source,  String? caption,  String? mimetype,  Uint8List? thumbnail)?  image,TResult? Function( MediaSource source,  String? caption,  String? mimetype,  Uint8List? thumbnail,  int? seconds,  int? width,  int? height,  bool gif,  bool round)?  video,TResult? Function( Int16List samples)?  voice,TResult? Function( MediaSource source,  String? mimetype,  int? seconds,  bool voice,  Uint8List? waveform)?  audio,TResult? Function( MediaSource source,  String fileName,  String? mimetype,  String? caption,  String? title,  int? pageCount,  Uint8List? thumbnail)?  document,TResult? Function( MediaSource source,  bool? animated)?  sticker,TResult? Function( Location location)?  location,TResult? Function( List<ContactCard> contacts)?  contacts,TResult? Function( String group,  String code,  String name,  String? caption,  DateTime? expires,  Uint8List? thumbnail)?  groupInvite,TResult? Function( Uint8List bytes)?  proto,}) {final _that = this;
switch (_that) {
case Outgoing_Text() when text != null:
return text(_that.text,_that.preview);case Outgoing_Image() when image != null:
return image(_that.source,_that.caption,_that.mimetype,_that.thumbnail);case Outgoing_Video() when video != null:
return video(_that.source,_that.caption,_that.mimetype,_that.thumbnail,_that.seconds,_that.width,_that.height,_that.gif,_that.round);case Outgoing_Voice() when voice != null:
return voice(_that.samples);case Outgoing_Audio() when audio != null:
return audio(_that.source,_that.mimetype,_that.seconds,_that.voice,_that.waveform);case Outgoing_Document() when document != null:
return document(_that.source,_that.fileName,_that.mimetype,_that.caption,_that.title,_that.pageCount,_that.thumbnail);case Outgoing_Sticker() when sticker != null:
return sticker(_that.source,_that.animated);case Outgoing_Location() when location != null:
return location(_that.location);case Outgoing_Contacts() when contacts != null:
return contacts(_that.contacts);case Outgoing_GroupInvite() when groupInvite != null:
return groupInvite(_that.group,_that.code,_that.name,_that.caption,_that.expires,_that.thumbnail);case Outgoing_Proto() when proto != null:
return proto(_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class Outgoing_Text extends Outgoing {
  const Outgoing_Text({required this.text, this.preview}): super._();
  

 final  String text;
 final  LinkPreview? preview;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_TextCopyWith<Outgoing_Text> get copyWith => _$Outgoing_TextCopyWithImpl<Outgoing_Text>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Text&&(identical(other.text, text) || other.text == text)&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode => Object.hash(runtimeType,text,preview);

@override
String toString() {
  return 'Outgoing.text(text: $text, preview: $preview)';
}


}

/// @nodoc
abstract mixin class $Outgoing_TextCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_TextCopyWith(Outgoing_Text value, $Res Function(Outgoing_Text) _then) = _$Outgoing_TextCopyWithImpl;
@useResult
$Res call({
 String text, LinkPreview? preview
});




}
/// @nodoc
class _$Outgoing_TextCopyWithImpl<$Res>
    implements $Outgoing_TextCopyWith<$Res> {
  _$Outgoing_TextCopyWithImpl(this._self, this._then);

  final Outgoing_Text _self;
  final $Res Function(Outgoing_Text) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,Object? preview = freezed,}) {
  return _then(Outgoing_Text(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as LinkPreview?,
  ));
}


}

/// @nodoc


class Outgoing_Image extends Outgoing {
  const Outgoing_Image({required this.source, this.caption, this.mimetype, this.thumbnail}): super._();
  

 final  MediaSource source;
 final  String? caption;
 final  String? mimetype;
 final  Uint8List? thumbnail;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_ImageCopyWith<Outgoing_Image> get copyWith => _$Outgoing_ImageCopyWithImpl<Outgoing_Image>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Image&&(identical(other.source, source) || other.source == source)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.mimetype, mimetype) || other.mimetype == mimetype)&&const DeepCollectionEquality().equals(other.thumbnail, thumbnail));
}


@override
int get hashCode => Object.hash(runtimeType,source,caption,mimetype,const DeepCollectionEquality().hash(thumbnail));

@override
String toString() {
  return 'Outgoing.image(source: $source, caption: $caption, mimetype: $mimetype, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class $Outgoing_ImageCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_ImageCopyWith(Outgoing_Image value, $Res Function(Outgoing_Image) _then) = _$Outgoing_ImageCopyWithImpl;
@useResult
$Res call({
 MediaSource source, String? caption, String? mimetype, Uint8List? thumbnail
});


$MediaSourceCopyWith<$Res> get source;

}
/// @nodoc
class _$Outgoing_ImageCopyWithImpl<$Res>
    implements $Outgoing_ImageCopyWith<$Res> {
  _$Outgoing_ImageCopyWithImpl(this._self, this._then);

  final Outgoing_Image _self;
  final $Res Function(Outgoing_Image) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? caption = freezed,Object? mimetype = freezed,Object? thumbnail = freezed,}) {
  return _then(Outgoing_Image(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MediaSource,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,mimetype: freezed == mimetype ? _self.mimetype : mimetype // ignore: cast_nullable_to_non_nullable
as String?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSourceCopyWith<$Res> get source {
  
  return $MediaSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

/// @nodoc


class Outgoing_Video extends Outgoing {
  const Outgoing_Video({required this.source, this.caption, this.mimetype, this.thumbnail, this.seconds, this.width, this.height, this.gif = false, this.round = false}): super._();
  

 final  MediaSource source;
 final  String? caption;
 final  String? mimetype;
 final  Uint8List? thumbnail;
 final  int? seconds;
 final  int? width;
 final  int? height;
@JsonKey() final  bool gif;
@JsonKey() final  bool round;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_VideoCopyWith<Outgoing_Video> get copyWith => _$Outgoing_VideoCopyWithImpl<Outgoing_Video>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Video&&(identical(other.source, source) || other.source == source)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.mimetype, mimetype) || other.mimetype == mimetype)&&const DeepCollectionEquality().equals(other.thumbnail, thumbnail)&&(identical(other.seconds, seconds) || other.seconds == seconds)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.gif, gif) || other.gif == gif)&&(identical(other.round, round) || other.round == round));
}


@override
int get hashCode => Object.hash(runtimeType,source,caption,mimetype,const DeepCollectionEquality().hash(thumbnail),seconds,width,height,gif,round);

@override
String toString() {
  return 'Outgoing.video(source: $source, caption: $caption, mimetype: $mimetype, thumbnail: $thumbnail, seconds: $seconds, width: $width, height: $height, gif: $gif, round: $round)';
}


}

/// @nodoc
abstract mixin class $Outgoing_VideoCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_VideoCopyWith(Outgoing_Video value, $Res Function(Outgoing_Video) _then) = _$Outgoing_VideoCopyWithImpl;
@useResult
$Res call({
 MediaSource source, String? caption, String? mimetype, Uint8List? thumbnail, int? seconds, int? width, int? height, bool gif, bool round
});


$MediaSourceCopyWith<$Res> get source;

}
/// @nodoc
class _$Outgoing_VideoCopyWithImpl<$Res>
    implements $Outgoing_VideoCopyWith<$Res> {
  _$Outgoing_VideoCopyWithImpl(this._self, this._then);

  final Outgoing_Video _self;
  final $Res Function(Outgoing_Video) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? caption = freezed,Object? mimetype = freezed,Object? thumbnail = freezed,Object? seconds = freezed,Object? width = freezed,Object? height = freezed,Object? gif = null,Object? round = null,}) {
  return _then(Outgoing_Video(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MediaSource,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,mimetype: freezed == mimetype ? _self.mimetype : mimetype // ignore: cast_nullable_to_non_nullable
as String?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as Uint8List?,seconds: freezed == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int?,width: freezed == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int?,height: freezed == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int?,gif: null == gif ? _self.gif : gif // ignore: cast_nullable_to_non_nullable
as bool,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSourceCopyWith<$Res> get source {
  
  return $MediaSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

/// @nodoc


class Outgoing_Voice extends Outgoing {
  const Outgoing_Voice({required this.samples}): super._();
  

 final  Int16List samples;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_VoiceCopyWith<Outgoing_Voice> get copyWith => _$Outgoing_VoiceCopyWithImpl<Outgoing_Voice>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Voice&&const DeepCollectionEquality().equals(other.samples, samples));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(samples));

@override
String toString() {
  return 'Outgoing.voice(samples: $samples)';
}


}

/// @nodoc
abstract mixin class $Outgoing_VoiceCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_VoiceCopyWith(Outgoing_Voice value, $Res Function(Outgoing_Voice) _then) = _$Outgoing_VoiceCopyWithImpl;
@useResult
$Res call({
 Int16List samples
});




}
/// @nodoc
class _$Outgoing_VoiceCopyWithImpl<$Res>
    implements $Outgoing_VoiceCopyWith<$Res> {
  _$Outgoing_VoiceCopyWithImpl(this._self, this._then);

  final Outgoing_Voice _self;
  final $Res Function(Outgoing_Voice) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? samples = null,}) {
  return _then(Outgoing_Voice(
samples: null == samples ? _self.samples : samples // ignore: cast_nullable_to_non_nullable
as Int16List,
  ));
}


}

/// @nodoc


class Outgoing_Audio extends Outgoing {
  const Outgoing_Audio({required this.source, this.mimetype, this.seconds, this.voice = false, this.waveform}): super._();
  

 final  MediaSource source;
 final  String? mimetype;
 final  int? seconds;
@JsonKey() final  bool voice;
 final  Uint8List? waveform;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_AudioCopyWith<Outgoing_Audio> get copyWith => _$Outgoing_AudioCopyWithImpl<Outgoing_Audio>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Audio&&(identical(other.source, source) || other.source == source)&&(identical(other.mimetype, mimetype) || other.mimetype == mimetype)&&(identical(other.seconds, seconds) || other.seconds == seconds)&&(identical(other.voice, voice) || other.voice == voice)&&const DeepCollectionEquality().equals(other.waveform, waveform));
}


@override
int get hashCode => Object.hash(runtimeType,source,mimetype,seconds,voice,const DeepCollectionEquality().hash(waveform));

@override
String toString() {
  return 'Outgoing.audio(source: $source, mimetype: $mimetype, seconds: $seconds, voice: $voice, waveform: $waveform)';
}


}

/// @nodoc
abstract mixin class $Outgoing_AudioCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_AudioCopyWith(Outgoing_Audio value, $Res Function(Outgoing_Audio) _then) = _$Outgoing_AudioCopyWithImpl;
@useResult
$Res call({
 MediaSource source, String? mimetype, int? seconds, bool voice, Uint8List? waveform
});


$MediaSourceCopyWith<$Res> get source;

}
/// @nodoc
class _$Outgoing_AudioCopyWithImpl<$Res>
    implements $Outgoing_AudioCopyWith<$Res> {
  _$Outgoing_AudioCopyWithImpl(this._self, this._then);

  final Outgoing_Audio _self;
  final $Res Function(Outgoing_Audio) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? mimetype = freezed,Object? seconds = freezed,Object? voice = null,Object? waveform = freezed,}) {
  return _then(Outgoing_Audio(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MediaSource,mimetype: freezed == mimetype ? _self.mimetype : mimetype // ignore: cast_nullable_to_non_nullable
as String?,seconds: freezed == seconds ? _self.seconds : seconds // ignore: cast_nullable_to_non_nullable
as int?,voice: null == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as bool,waveform: freezed == waveform ? _self.waveform : waveform // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSourceCopyWith<$Res> get source {
  
  return $MediaSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

/// @nodoc


class Outgoing_Document extends Outgoing {
  const Outgoing_Document({required this.source, required this.fileName, this.mimetype, this.caption, this.title, this.pageCount, this.thumbnail}): super._();
  

 final  MediaSource source;
 final  String fileName;
 final  String? mimetype;
 final  String? caption;
 final  String? title;
 final  int? pageCount;
 final  Uint8List? thumbnail;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_DocumentCopyWith<Outgoing_Document> get copyWith => _$Outgoing_DocumentCopyWithImpl<Outgoing_Document>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Document&&(identical(other.source, source) || other.source == source)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.mimetype, mimetype) || other.mimetype == mimetype)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.title, title) || other.title == title)&&(identical(other.pageCount, pageCount) || other.pageCount == pageCount)&&const DeepCollectionEquality().equals(other.thumbnail, thumbnail));
}


@override
int get hashCode => Object.hash(runtimeType,source,fileName,mimetype,caption,title,pageCount,const DeepCollectionEquality().hash(thumbnail));

@override
String toString() {
  return 'Outgoing.document(source: $source, fileName: $fileName, mimetype: $mimetype, caption: $caption, title: $title, pageCount: $pageCount, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class $Outgoing_DocumentCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_DocumentCopyWith(Outgoing_Document value, $Res Function(Outgoing_Document) _then) = _$Outgoing_DocumentCopyWithImpl;
@useResult
$Res call({
 MediaSource source, String fileName, String? mimetype, String? caption, String? title, int? pageCount, Uint8List? thumbnail
});


$MediaSourceCopyWith<$Res> get source;

}
/// @nodoc
class _$Outgoing_DocumentCopyWithImpl<$Res>
    implements $Outgoing_DocumentCopyWith<$Res> {
  _$Outgoing_DocumentCopyWithImpl(this._self, this._then);

  final Outgoing_Document _self;
  final $Res Function(Outgoing_Document) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? fileName = null,Object? mimetype = freezed,Object? caption = freezed,Object? title = freezed,Object? pageCount = freezed,Object? thumbnail = freezed,}) {
  return _then(Outgoing_Document(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MediaSource,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,mimetype: freezed == mimetype ? _self.mimetype : mimetype // ignore: cast_nullable_to_non_nullable
as String?,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,pageCount: freezed == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSourceCopyWith<$Res> get source {
  
  return $MediaSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

/// @nodoc


class Outgoing_Sticker extends Outgoing {
  const Outgoing_Sticker({required this.source, this.animated}): super._();
  

 final  MediaSource source;
 final  bool? animated;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_StickerCopyWith<Outgoing_Sticker> get copyWith => _$Outgoing_StickerCopyWithImpl<Outgoing_Sticker>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Sticker&&(identical(other.source, source) || other.source == source)&&(identical(other.animated, animated) || other.animated == animated));
}


@override
int get hashCode => Object.hash(runtimeType,source,animated);

@override
String toString() {
  return 'Outgoing.sticker(source: $source, animated: $animated)';
}


}

/// @nodoc
abstract mixin class $Outgoing_StickerCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_StickerCopyWith(Outgoing_Sticker value, $Res Function(Outgoing_Sticker) _then) = _$Outgoing_StickerCopyWithImpl;
@useResult
$Res call({
 MediaSource source, bool? animated
});


$MediaSourceCopyWith<$Res> get source;

}
/// @nodoc
class _$Outgoing_StickerCopyWithImpl<$Res>
    implements $Outgoing_StickerCopyWith<$Res> {
  _$Outgoing_StickerCopyWithImpl(this._self, this._then);

  final Outgoing_Sticker _self;
  final $Res Function(Outgoing_Sticker) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? animated = freezed,}) {
  return _then(Outgoing_Sticker(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MediaSource,animated: freezed == animated ? _self.animated : animated // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSourceCopyWith<$Res> get source {
  
  return $MediaSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

/// @nodoc


class Outgoing_Location extends Outgoing {
  const Outgoing_Location({required this.location}): super._();
  

 final  Location location;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_LocationCopyWith<Outgoing_Location> get copyWith => _$Outgoing_LocationCopyWithImpl<Outgoing_Location>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Location&&(identical(other.location, location) || other.location == location));
}


@override
int get hashCode => Object.hash(runtimeType,location);

@override
String toString() {
  return 'Outgoing.location(location: $location)';
}


}

/// @nodoc
abstract mixin class $Outgoing_LocationCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_LocationCopyWith(Outgoing_Location value, $Res Function(Outgoing_Location) _then) = _$Outgoing_LocationCopyWithImpl;
@useResult
$Res call({
 Location location
});




}
/// @nodoc
class _$Outgoing_LocationCopyWithImpl<$Res>
    implements $Outgoing_LocationCopyWith<$Res> {
  _$Outgoing_LocationCopyWithImpl(this._self, this._then);

  final Outgoing_Location _self;
  final $Res Function(Outgoing_Location) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? location = null,}) {
  return _then(Outgoing_Location(
location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as Location,
  ));
}


}

/// @nodoc


class Outgoing_Contacts extends Outgoing {
  const Outgoing_Contacts({required final  List<ContactCard> contacts}): _contacts = contacts,super._();
  

 final  List<ContactCard> _contacts;
 List<ContactCard> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}


/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_ContactsCopyWith<Outgoing_Contacts> get copyWith => _$Outgoing_ContactsCopyWithImpl<Outgoing_Contacts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Contacts&&const DeepCollectionEquality().equals(other._contacts, _contacts));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_contacts));

@override
String toString() {
  return 'Outgoing.contacts(contacts: $contacts)';
}


}

/// @nodoc
abstract mixin class $Outgoing_ContactsCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_ContactsCopyWith(Outgoing_Contacts value, $Res Function(Outgoing_Contacts) _then) = _$Outgoing_ContactsCopyWithImpl;
@useResult
$Res call({
 List<ContactCard> contacts
});




}
/// @nodoc
class _$Outgoing_ContactsCopyWithImpl<$Res>
    implements $Outgoing_ContactsCopyWith<$Res> {
  _$Outgoing_ContactsCopyWithImpl(this._self, this._then);

  final Outgoing_Contacts _self;
  final $Res Function(Outgoing_Contacts) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? contacts = null,}) {
  return _then(Outgoing_Contacts(
contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<ContactCard>,
  ));
}


}

/// @nodoc


class Outgoing_GroupInvite extends Outgoing {
  const Outgoing_GroupInvite({required this.group, required this.code, required this.name, this.caption, this.expires, this.thumbnail}): super._();
  

 final  String group;
 final  String code;
 final  String name;
 final  String? caption;
 final  DateTime? expires;
 final  Uint8List? thumbnail;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_GroupInviteCopyWith<Outgoing_GroupInvite> get copyWith => _$Outgoing_GroupInviteCopyWithImpl<Outgoing_GroupInvite>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_GroupInvite&&(identical(other.group, group) || other.group == group)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.expires, expires) || other.expires == expires)&&const DeepCollectionEquality().equals(other.thumbnail, thumbnail));
}


@override
int get hashCode => Object.hash(runtimeType,group,code,name,caption,expires,const DeepCollectionEquality().hash(thumbnail));

@override
String toString() {
  return 'Outgoing.groupInvite(group: $group, code: $code, name: $name, caption: $caption, expires: $expires, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class $Outgoing_GroupInviteCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_GroupInviteCopyWith(Outgoing_GroupInvite value, $Res Function(Outgoing_GroupInvite) _then) = _$Outgoing_GroupInviteCopyWithImpl;
@useResult
$Res call({
 String group, String code, String name, String? caption, DateTime? expires, Uint8List? thumbnail
});




}
/// @nodoc
class _$Outgoing_GroupInviteCopyWithImpl<$Res>
    implements $Outgoing_GroupInviteCopyWith<$Res> {
  _$Outgoing_GroupInviteCopyWithImpl(this._self, this._then);

  final Outgoing_GroupInvite _self;
  final $Res Function(Outgoing_GroupInvite) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,Object? code = null,Object? name = null,Object? caption = freezed,Object? expires = freezed,Object? thumbnail = freezed,}) {
  return _then(Outgoing_GroupInvite(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,expires: freezed == expires ? _self.expires : expires // ignore: cast_nullable_to_non_nullable
as DateTime?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}


}

/// @nodoc


class Outgoing_Proto extends Outgoing {
  const Outgoing_Proto({required this.bytes}): super._();
  

 final  Uint8List bytes;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Outgoing_ProtoCopyWith<Outgoing_Proto> get copyWith => _$Outgoing_ProtoCopyWithImpl<Outgoing_Proto>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outgoing_Proto&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bytes));

@override
String toString() {
  return 'Outgoing.proto(bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $Outgoing_ProtoCopyWith<$Res> implements $OutgoingCopyWith<$Res> {
  factory $Outgoing_ProtoCopyWith(Outgoing_Proto value, $Res Function(Outgoing_Proto) _then) = _$Outgoing_ProtoCopyWithImpl;
@useResult
$Res call({
 Uint8List bytes
});




}
/// @nodoc
class _$Outgoing_ProtoCopyWithImpl<$Res>
    implements $Outgoing_ProtoCopyWith<$Res> {
  _$Outgoing_ProtoCopyWithImpl(this._self, this._then);

  final Outgoing_Proto _self;
  final $Res Function(Outgoing_Proto) _then;

/// Create a copy of Outgoing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bytes = null,}) {
  return _then(Outgoing_Proto(
bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

// dart format on
