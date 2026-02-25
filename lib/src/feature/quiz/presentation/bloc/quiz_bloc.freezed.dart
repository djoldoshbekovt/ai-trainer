// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizEvent()';
}


}

/// @nodoc
class $QuizEventCopyWith<$Res>  {
$QuizEventCopyWith(QuizEvent _, $Res Function(QuizEvent) __);
}


/// Adds pattern-matching-related methods to [QuizEvent].
extension QuizEventPatterns on QuizEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuizLoadRequested value)?  loadRequested,TResult Function( QuizAnswerSelected value)?  answerSelected,TResult Function( QuizHintRequested value)?  hintRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuizLoadRequested() when loadRequested != null:
return loadRequested(_that);case QuizAnswerSelected() when answerSelected != null:
return answerSelected(_that);case QuizHintRequested() when hintRequested != null:
return hintRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuizLoadRequested value)  loadRequested,required TResult Function( QuizAnswerSelected value)  answerSelected,required TResult Function( QuizHintRequested value)  hintRequested,}){
final _that = this;
switch (_that) {
case QuizLoadRequested():
return loadRequested(_that);case QuizAnswerSelected():
return answerSelected(_that);case QuizHintRequested():
return hintRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuizLoadRequested value)?  loadRequested,TResult? Function( QuizAnswerSelected value)?  answerSelected,TResult? Function( QuizHintRequested value)?  hintRequested,}){
final _that = this;
switch (_that) {
case QuizLoadRequested() when loadRequested != null:
return loadRequested(_that);case QuizAnswerSelected() when answerSelected != null:
return answerSelected(_that);case QuizHintRequested() when hintRequested != null:
return hintRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function( int optionIndex)?  answerSelected,TResult Function()?  hintRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuizLoadRequested() when loadRequested != null:
return loadRequested();case QuizAnswerSelected() when answerSelected != null:
return answerSelected(_that.optionIndex);case QuizHintRequested() when hintRequested != null:
return hintRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function( int optionIndex)  answerSelected,required TResult Function()  hintRequested,}) {final _that = this;
switch (_that) {
case QuizLoadRequested():
return loadRequested();case QuizAnswerSelected():
return answerSelected(_that.optionIndex);case QuizHintRequested():
return hintRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function( int optionIndex)?  answerSelected,TResult? Function()?  hintRequested,}) {final _that = this;
switch (_that) {
case QuizLoadRequested() when loadRequested != null:
return loadRequested();case QuizAnswerSelected() when answerSelected != null:
return answerSelected(_that.optionIndex);case QuizHintRequested() when hintRequested != null:
return hintRequested();case _:
  return null;

}
}

}

/// @nodoc


class QuizLoadRequested implements QuizEvent {
  const QuizLoadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizLoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizEvent.loadRequested()';
}


}




/// @nodoc


class QuizAnswerSelected implements QuizEvent {
  const QuizAnswerSelected(this.optionIndex);
  

 final  int optionIndex;

/// Create a copy of QuizEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizAnswerSelectedCopyWith<QuizAnswerSelected> get copyWith => _$QuizAnswerSelectedCopyWithImpl<QuizAnswerSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizAnswerSelected&&(identical(other.optionIndex, optionIndex) || other.optionIndex == optionIndex));
}


@override
int get hashCode => Object.hash(runtimeType,optionIndex);

@override
String toString() {
  return 'QuizEvent.answerSelected(optionIndex: $optionIndex)';
}


}

/// @nodoc
abstract mixin class $QuizAnswerSelectedCopyWith<$Res> implements $QuizEventCopyWith<$Res> {
  factory $QuizAnswerSelectedCopyWith(QuizAnswerSelected value, $Res Function(QuizAnswerSelected) _then) = _$QuizAnswerSelectedCopyWithImpl;
@useResult
$Res call({
 int optionIndex
});




}
/// @nodoc
class _$QuizAnswerSelectedCopyWithImpl<$Res>
    implements $QuizAnswerSelectedCopyWith<$Res> {
  _$QuizAnswerSelectedCopyWithImpl(this._self, this._then);

  final QuizAnswerSelected _self;
  final $Res Function(QuizAnswerSelected) _then;

/// Create a copy of QuizEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? optionIndex = null,}) {
  return _then(QuizAnswerSelected(
null == optionIndex ? _self.optionIndex : optionIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class QuizHintRequested implements QuizEvent {
  const QuizHintRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizHintRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizEvent.hintRequested()';
}


}




/// @nodoc
mixin _$QuizState {

 RequestStatus<List<Question>> get status; List<Question> get questions; int get currentIndex; int? get selectedOptionIndex; bool? get isLastAnswerCorrect; bool get isCompleted; bool get isFromCache; int get correctCount; RequestStatus<String> get hintStatus;
/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizStateCopyWith<QuizState> get copyWith => _$QuizStateCopyWithImpl<QuizState>(this as QuizState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.questions, questions)&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&(identical(other.selectedOptionIndex, selectedOptionIndex) || other.selectedOptionIndex == selectedOptionIndex)&&(identical(other.isLastAnswerCorrect, isLastAnswerCorrect) || other.isLastAnswerCorrect == isLastAnswerCorrect)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.hintStatus, hintStatus) || other.hintStatus == hintStatus));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(questions),currentIndex,selectedOptionIndex,isLastAnswerCorrect,isCompleted,isFromCache,correctCount,hintStatus);

@override
String toString() {
  return 'QuizState(status: $status, questions: $questions, currentIndex: $currentIndex, selectedOptionIndex: $selectedOptionIndex, isLastAnswerCorrect: $isLastAnswerCorrect, isCompleted: $isCompleted, isFromCache: $isFromCache, correctCount: $correctCount, hintStatus: $hintStatus)';
}


}

/// @nodoc
abstract mixin class $QuizStateCopyWith<$Res>  {
  factory $QuizStateCopyWith(QuizState value, $Res Function(QuizState) _then) = _$QuizStateCopyWithImpl;
@useResult
$Res call({
 RequestStatus<List<Question>> status, List<Question> questions, int currentIndex, int? selectedOptionIndex, bool? isLastAnswerCorrect, bool isCompleted, bool isFromCache, int correctCount, RequestStatus<String> hintStatus
});


$RequestStatusCopyWith<List<Question>, $Res> get status;$RequestStatusCopyWith<String, $Res> get hintStatus;

}
/// @nodoc
class _$QuizStateCopyWithImpl<$Res>
    implements $QuizStateCopyWith<$Res> {
  _$QuizStateCopyWithImpl(this._self, this._then);

  final QuizState _self;
  final $Res Function(QuizState) _then;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? questions = null,Object? currentIndex = null,Object? selectedOptionIndex = freezed,Object? isLastAnswerCorrect = freezed,Object? isCompleted = null,Object? isFromCache = null,Object? correctCount = null,Object? hintStatus = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus<List<Question>>,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<Question>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,selectedOptionIndex: freezed == selectedOptionIndex ? _self.selectedOptionIndex : selectedOptionIndex // ignore: cast_nullable_to_non_nullable
as int?,isLastAnswerCorrect: freezed == isLastAnswerCorrect ? _self.isLastAnswerCorrect : isLastAnswerCorrect // ignore: cast_nullable_to_non_nullable
as bool?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,hintStatus: null == hintStatus ? _self.hintStatus : hintStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus<String>,
  ));
}
/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestStatusCopyWith<List<Question>, $Res> get status {
  
  return $RequestStatusCopyWith<List<Question>, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestStatusCopyWith<String, $Res> get hintStatus {
  
  return $RequestStatusCopyWith<String, $Res>(_self.hintStatus, (value) {
    return _then(_self.copyWith(hintStatus: value));
  });
}
}


/// Adds pattern-matching-related methods to [QuizState].
extension QuizStatePatterns on QuizState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizState value)  $default,){
final _that = this;
switch (_that) {
case _QuizState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizState value)?  $default,){
final _that = this;
switch (_that) {
case _QuizState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RequestStatus<List<Question>> status,  List<Question> questions,  int currentIndex,  int? selectedOptionIndex,  bool? isLastAnswerCorrect,  bool isCompleted,  bool isFromCache,  int correctCount,  RequestStatus<String> hintStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizState() when $default != null:
return $default(_that.status,_that.questions,_that.currentIndex,_that.selectedOptionIndex,_that.isLastAnswerCorrect,_that.isCompleted,_that.isFromCache,_that.correctCount,_that.hintStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RequestStatus<List<Question>> status,  List<Question> questions,  int currentIndex,  int? selectedOptionIndex,  bool? isLastAnswerCorrect,  bool isCompleted,  bool isFromCache,  int correctCount,  RequestStatus<String> hintStatus)  $default,) {final _that = this;
switch (_that) {
case _QuizState():
return $default(_that.status,_that.questions,_that.currentIndex,_that.selectedOptionIndex,_that.isLastAnswerCorrect,_that.isCompleted,_that.isFromCache,_that.correctCount,_that.hintStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RequestStatus<List<Question>> status,  List<Question> questions,  int currentIndex,  int? selectedOptionIndex,  bool? isLastAnswerCorrect,  bool isCompleted,  bool isFromCache,  int correctCount,  RequestStatus<String> hintStatus)?  $default,) {final _that = this;
switch (_that) {
case _QuizState() when $default != null:
return $default(_that.status,_that.questions,_that.currentIndex,_that.selectedOptionIndex,_that.isLastAnswerCorrect,_that.isCompleted,_that.isFromCache,_that.correctCount,_that.hintStatus);case _:
  return null;

}
}

}

/// @nodoc


class _QuizState extends QuizState {
  const _QuizState({this.status = const RequestStatus<List<Question>>.idle(), final  List<Question> questions = const <Question>[], this.currentIndex = 0, this.selectedOptionIndex, this.isLastAnswerCorrect, this.isCompleted = false, this.isFromCache = false, this.correctCount = 0, this.hintStatus = const RequestStatus<String>.idle()}): _questions = questions,super._();
  

@override@JsonKey() final  RequestStatus<List<Question>> status;
 final  List<Question> _questions;
@override@JsonKey() List<Question> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

@override@JsonKey() final  int currentIndex;
@override final  int? selectedOptionIndex;
@override final  bool? isLastAnswerCorrect;
@override@JsonKey() final  bool isCompleted;
@override@JsonKey() final  bool isFromCache;
@override@JsonKey() final  int correctCount;
@override@JsonKey() final  RequestStatus<String> hintStatus;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizStateCopyWith<_QuizState> get copyWith => __$QuizStateCopyWithImpl<_QuizState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._questions, _questions)&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&(identical(other.selectedOptionIndex, selectedOptionIndex) || other.selectedOptionIndex == selectedOptionIndex)&&(identical(other.isLastAnswerCorrect, isLastAnswerCorrect) || other.isLastAnswerCorrect == isLastAnswerCorrect)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache)&&(identical(other.correctCount, correctCount) || other.correctCount == correctCount)&&(identical(other.hintStatus, hintStatus) || other.hintStatus == hintStatus));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_questions),currentIndex,selectedOptionIndex,isLastAnswerCorrect,isCompleted,isFromCache,correctCount,hintStatus);

@override
String toString() {
  return 'QuizState(status: $status, questions: $questions, currentIndex: $currentIndex, selectedOptionIndex: $selectedOptionIndex, isLastAnswerCorrect: $isLastAnswerCorrect, isCompleted: $isCompleted, isFromCache: $isFromCache, correctCount: $correctCount, hintStatus: $hintStatus)';
}


}

/// @nodoc
abstract mixin class _$QuizStateCopyWith<$Res> implements $QuizStateCopyWith<$Res> {
  factory _$QuizStateCopyWith(_QuizState value, $Res Function(_QuizState) _then) = __$QuizStateCopyWithImpl;
@override @useResult
$Res call({
 RequestStatus<List<Question>> status, List<Question> questions, int currentIndex, int? selectedOptionIndex, bool? isLastAnswerCorrect, bool isCompleted, bool isFromCache, int correctCount, RequestStatus<String> hintStatus
});


@override $RequestStatusCopyWith<List<Question>, $Res> get status;@override $RequestStatusCopyWith<String, $Res> get hintStatus;

}
/// @nodoc
class __$QuizStateCopyWithImpl<$Res>
    implements _$QuizStateCopyWith<$Res> {
  __$QuizStateCopyWithImpl(this._self, this._then);

  final _QuizState _self;
  final $Res Function(_QuizState) _then;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? questions = null,Object? currentIndex = null,Object? selectedOptionIndex = freezed,Object? isLastAnswerCorrect = freezed,Object? isCompleted = null,Object? isFromCache = null,Object? correctCount = null,Object? hintStatus = null,}) {
  return _then(_QuizState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus<List<Question>>,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<Question>,currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,selectedOptionIndex: freezed == selectedOptionIndex ? _self.selectedOptionIndex : selectedOptionIndex // ignore: cast_nullable_to_non_nullable
as int?,isLastAnswerCorrect: freezed == isLastAnswerCorrect ? _self.isLastAnswerCorrect : isLastAnswerCorrect // ignore: cast_nullable_to_non_nullable
as bool?,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,correctCount: null == correctCount ? _self.correctCount : correctCount // ignore: cast_nullable_to_non_nullable
as int,hintStatus: null == hintStatus ? _self.hintStatus : hintStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus<String>,
  ));
}

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestStatusCopyWith<List<Question>, $Res> get status {
  
  return $RequestStatusCopyWith<List<Question>, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RequestStatusCopyWith<String, $Res> get hintStatus {
  
  return $RequestStatusCopyWith<String, $Res>(_self.hintStatus, (value) {
    return _then(_self.copyWith(hintStatus: value));
  });
}
}

// dart format on
