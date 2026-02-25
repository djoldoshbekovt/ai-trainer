// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subjects_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubjectsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SubjectsEvent()';
}


}

/// @nodoc
class $SubjectsEventCopyWith<$Res>  {
$SubjectsEventCopyWith(SubjectsEvent _, $Res Function(SubjectsEvent) __);
}


/// Adds pattern-matching-related methods to [SubjectsEvent].
extension SubjectsEventPatterns on SubjectsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadRequestedEvent value)?  loadRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadRequestedEvent() when loadRequested != null:
return loadRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadRequestedEvent value)  loadRequested,}){
final _that = this;
switch (_that) {
case _LoadRequestedEvent():
return loadRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadRequestedEvent value)?  loadRequested,}){
final _that = this;
switch (_that) {
case _LoadRequestedEvent() when loadRequested != null:
return loadRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadRequestedEvent() when loadRequested != null:
return loadRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,}) {final _that = this;
switch (_that) {
case _LoadRequestedEvent():
return loadRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,}) {final _that = this;
switch (_that) {
case _LoadRequestedEvent() when loadRequested != null:
return loadRequested();case _:
  return null;

}
}

}

/// @nodoc


class _LoadRequestedEvent implements SubjectsEvent {
  const _LoadRequestedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadRequestedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SubjectsEvent.loadRequested()';
}


}




/// @nodoc
mixin _$SubjectsState {

 RequestStatus<List<Subject>> get status; List<Subject> get subjects; bool get isFromCache;
/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectsStateCopyWith<SubjectsState> get copyWith => _$SubjectsStateCopyWithImpl<SubjectsState>(this as SubjectsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.subjects, subjects)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(subjects),isFromCache);

@override
String toString() {
  return 'SubjectsState(status: $status, subjects: $subjects, isFromCache: $isFromCache)';
}


}

/// @nodoc
abstract mixin class $SubjectsStateCopyWith<$Res>  {
  factory $SubjectsStateCopyWith(SubjectsState value, $Res Function(SubjectsState) _then) = _$SubjectsStateCopyWithImpl;
@useResult
$Res call({
 RequestStatus<List<Subject>> status, List<Subject> subjects, bool isFromCache
});


$RequestStatusCopyWith<List<Subject>, $Res> get status;

}
/// @nodoc
class _$SubjectsStateCopyWithImpl<$Res>
    implements $SubjectsStateCopyWith<$Res> {
  _$SubjectsStateCopyWithImpl(this._self, this._then);

  final SubjectsState _self;
  final $Res Function(SubjectsState) _then;

/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? subjects = null,Object? isFromCache = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus<List<Subject>>,subjects: null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<Subject>,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestStatusCopyWith<List<Subject>, $Res> get status {
  
  return $RequestStatusCopyWith<List<Subject>, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubjectsState].
extension SubjectsStatePatterns on SubjectsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectsState value)  $default,){
final _that = this;
switch (_that) {
case _SubjectsState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectsState value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RequestStatus<List<Subject>> status,  List<Subject> subjects,  bool isFromCache)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectsState() when $default != null:
return $default(_that.status,_that.subjects,_that.isFromCache);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RequestStatus<List<Subject>> status,  List<Subject> subjects,  bool isFromCache)  $default,) {final _that = this;
switch (_that) {
case _SubjectsState():
return $default(_that.status,_that.subjects,_that.isFromCache);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RequestStatus<List<Subject>> status,  List<Subject> subjects,  bool isFromCache)?  $default,) {final _that = this;
switch (_that) {
case _SubjectsState() when $default != null:
return $default(_that.status,_that.subjects,_that.isFromCache);case _:
  return null;

}
}

}

/// @nodoc


class _SubjectsState implements SubjectsState {
  const _SubjectsState({this.status = const RequestStatus<List<Subject>>.idle(), final  List<Subject> subjects = const <Subject>[], this.isFromCache = false}): _subjects = subjects;
  

@override@JsonKey() final  RequestStatus<List<Subject>> status;
 final  List<Subject> _subjects;
@override@JsonKey() List<Subject> get subjects {
  if (_subjects is EqualUnmodifiableListView) return _subjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subjects);
}

@override@JsonKey() final  bool isFromCache;

/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectsStateCopyWith<_SubjectsState> get copyWith => __$SubjectsStateCopyWithImpl<_SubjectsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._subjects, _subjects)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_subjects),isFromCache);

@override
String toString() {
  return 'SubjectsState(status: $status, subjects: $subjects, isFromCache: $isFromCache)';
}


}

/// @nodoc
abstract mixin class _$SubjectsStateCopyWith<$Res> implements $SubjectsStateCopyWith<$Res> {
  factory _$SubjectsStateCopyWith(_SubjectsState value, $Res Function(_SubjectsState) _then) = __$SubjectsStateCopyWithImpl;
@override @useResult
$Res call({
 RequestStatus<List<Subject>> status, List<Subject> subjects, bool isFromCache
});


@override $RequestStatusCopyWith<List<Subject>, $Res> get status;

}
/// @nodoc
class __$SubjectsStateCopyWithImpl<$Res>
    implements _$SubjectsStateCopyWith<$Res> {
  __$SubjectsStateCopyWithImpl(this._self, this._then);

  final _SubjectsState _self;
  final $Res Function(_SubjectsState) _then;

/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? subjects = null,Object? isFromCache = null,}) {
  return _then(_SubjectsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus<List<Subject>>,subjects: null == subjects ? _self._subjects : subjects // ignore: cast_nullable_to_non_nullable
as List<Subject>,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SubjectsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestStatusCopyWith<List<Subject>, $Res> get status {
  
  return $RequestStatusCopyWith<List<Subject>, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
