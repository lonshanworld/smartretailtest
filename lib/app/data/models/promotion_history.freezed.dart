// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promotion_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PromotionHistory _$PromotionHistoryFromJson(Map<String, dynamic> json) {
  return _PromotionHistory.fromJson(json);
}

/// @nodoc
mixin _$PromotionHistory {
  int get id => throw _privateConstructorUsedError;
  int get promotionId => throw _privateConstructorUsedError;
  int get transactionId => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;

  /// Serializes this PromotionHistory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PromotionHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PromotionHistoryCopyWith<PromotionHistory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PromotionHistoryCopyWith<$Res> {
  factory $PromotionHistoryCopyWith(
    PromotionHistory value,
    $Res Function(PromotionHistory) then,
  ) = _$PromotionHistoryCopyWithImpl<$Res, PromotionHistory>;
  @useResult
  $Res call({
    int id,
    int promotionId,
    int transactionId,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class _$PromotionHistoryCopyWithImpl<$Res, $Val extends PromotionHistory>
    implements $PromotionHistoryCopyWith<$Res> {
  _$PromotionHistoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PromotionHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? promotionId = null,
    Object? transactionId = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            promotionId: null == promotionId
                ? _value.promotionId
                : promotionId // ignore: cast_nullable_to_non_nullable
                      as int,
            transactionId: null == transactionId
                ? _value.transactionId
                : transactionId // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            deletedAt: freezed == deletedAt
                ? _value.deletedAt
                : deletedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PromotionHistoryImplCopyWith<$Res>
    implements $PromotionHistoryCopyWith<$Res> {
  factory _$$PromotionHistoryImplCopyWith(
    _$PromotionHistoryImpl value,
    $Res Function(_$PromotionHistoryImpl) then,
  ) = __$$PromotionHistoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int promotionId,
    int transactionId,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class __$$PromotionHistoryImplCopyWithImpl<$Res>
    extends _$PromotionHistoryCopyWithImpl<$Res, _$PromotionHistoryImpl>
    implements _$$PromotionHistoryImplCopyWith<$Res> {
  __$$PromotionHistoryImplCopyWithImpl(
    _$PromotionHistoryImpl _value,
    $Res Function(_$PromotionHistoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PromotionHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? promotionId = null,
    Object? transactionId = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(
      _$PromotionHistoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        promotionId: null == promotionId
            ? _value.promotionId
            : promotionId // ignore: cast_nullable_to_non_nullable
                  as int,
        transactionId: null == transactionId
            ? _value.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deletedAt: freezed == deletedAt
            ? _value.deletedAt
            : deletedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PromotionHistoryImpl implements _PromotionHistory {
  const _$PromotionHistoryImpl({
    required this.id,
    required this.promotionId,
    required this.transactionId,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory _$PromotionHistoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$PromotionHistoryImplFromJson(json);

  @override
  final int id;
  @override
  final int promotionId;
  @override
  final int transactionId;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? deletedAt;

  @override
  String toString() {
    return 'PromotionHistory(id: $id, promotionId: $promotionId, transactionId: $transactionId, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PromotionHistoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.promotionId, promotionId) ||
                other.promotionId == promotionId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    promotionId,
    transactionId,
    createdAt,
    updatedAt,
    deletedAt,
  );

  /// Create a copy of PromotionHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PromotionHistoryImplCopyWith<_$PromotionHistoryImpl> get copyWith =>
      __$$PromotionHistoryImplCopyWithImpl<_$PromotionHistoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PromotionHistoryImplToJson(this);
  }
}

abstract class _PromotionHistory implements PromotionHistory {
  const factory _PromotionHistory({
    required final int id,
    required final int promotionId,
    required final int transactionId,
    required final DateTime createdAt,
    final DateTime? updatedAt,
    final DateTime? deletedAt,
  }) = _$PromotionHistoryImpl;

  factory _PromotionHistory.fromJson(Map<String, dynamic> json) =
      _$PromotionHistoryImpl.fromJson;

  @override
  int get id;
  @override
  int get promotionId;
  @override
  int get transactionId;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get deletedAt;

  /// Create a copy of PromotionHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PromotionHistoryImplCopyWith<_$PromotionHistoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
