// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StockHistory _$StockHistoryFromJson(Map<String, dynamic> json) {
  return _StockHistory.fromJson(json);
}

/// @nodoc
mixin _$StockHistory {
  int get id => throw _privateConstructorUsedError;
  int? get providerUserId => throw _privateConstructorUsedError;
  int? get recipientUserId => throw _privateConstructorUsedError;
  StockHistoryType get stockHistoryType => throw _privateConstructorUsedError;
  DeliveryType get deliveryType => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;

  /// Serializes this StockHistory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StockHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StockHistoryCopyWith<StockHistory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockHistoryCopyWith<$Res> {
  factory $StockHistoryCopyWith(
    StockHistory value,
    $Res Function(StockHistory) then,
  ) = _$StockHistoryCopyWithImpl<$Res, StockHistory>;
  @useResult
  $Res call({
    int id,
    int? providerUserId,
    int? recipientUserId,
    StockHistoryType stockHistoryType,
    DeliveryType deliveryType,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class _$StockHistoryCopyWithImpl<$Res, $Val extends StockHistory>
    implements $StockHistoryCopyWith<$Res> {
  _$StockHistoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StockHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? providerUserId = freezed,
    Object? recipientUserId = freezed,
    Object? stockHistoryType = null,
    Object? deliveryType = null,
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
            providerUserId: freezed == providerUserId
                ? _value.providerUserId
                : providerUserId // ignore: cast_nullable_to_non_nullable
                      as int?,
            recipientUserId: freezed == recipientUserId
                ? _value.recipientUserId
                : recipientUserId // ignore: cast_nullable_to_non_nullable
                      as int?,
            stockHistoryType: null == stockHistoryType
                ? _value.stockHistoryType
                : stockHistoryType // ignore: cast_nullable_to_non_nullable
                      as StockHistoryType,
            deliveryType: null == deliveryType
                ? _value.deliveryType
                : deliveryType // ignore: cast_nullable_to_non_nullable
                      as DeliveryType,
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
abstract class _$$StockHistoryImplCopyWith<$Res>
    implements $StockHistoryCopyWith<$Res> {
  factory _$$StockHistoryImplCopyWith(
    _$StockHistoryImpl value,
    $Res Function(_$StockHistoryImpl) then,
  ) = __$$StockHistoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int? providerUserId,
    int? recipientUserId,
    StockHistoryType stockHistoryType,
    DeliveryType deliveryType,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class __$$StockHistoryImplCopyWithImpl<$Res>
    extends _$StockHistoryCopyWithImpl<$Res, _$StockHistoryImpl>
    implements _$$StockHistoryImplCopyWith<$Res> {
  __$$StockHistoryImplCopyWithImpl(
    _$StockHistoryImpl _value,
    $Res Function(_$StockHistoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? providerUserId = freezed,
    Object? recipientUserId = freezed,
    Object? stockHistoryType = null,
    Object? deliveryType = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(
      _$StockHistoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        providerUserId: freezed == providerUserId
            ? _value.providerUserId
            : providerUserId // ignore: cast_nullable_to_non_nullable
                  as int?,
        recipientUserId: freezed == recipientUserId
            ? _value.recipientUserId
            : recipientUserId // ignore: cast_nullable_to_non_nullable
                  as int?,
        stockHistoryType: null == stockHistoryType
            ? _value.stockHistoryType
            : stockHistoryType // ignore: cast_nullable_to_non_nullable
                  as StockHistoryType,
        deliveryType: null == deliveryType
            ? _value.deliveryType
            : deliveryType // ignore: cast_nullable_to_non_nullable
                  as DeliveryType,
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
class _$StockHistoryImpl implements _StockHistory {
  const _$StockHistoryImpl({
    required this.id,
    this.providerUserId,
    this.recipientUserId,
    required this.stockHistoryType,
    required this.deliveryType,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory _$StockHistoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$StockHistoryImplFromJson(json);

  @override
  final int id;
  @override
  final int? providerUserId;
  @override
  final int? recipientUserId;
  @override
  final StockHistoryType stockHistoryType;
  @override
  final DeliveryType deliveryType;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? deletedAt;

  @override
  String toString() {
    return 'StockHistory(id: $id, providerUserId: $providerUserId, recipientUserId: $recipientUserId, stockHistoryType: $stockHistoryType, deliveryType: $deliveryType, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockHistoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.providerUserId, providerUserId) ||
                other.providerUserId == providerUserId) &&
            (identical(other.recipientUserId, recipientUserId) ||
                other.recipientUserId == recipientUserId) &&
            (identical(other.stockHistoryType, stockHistoryType) ||
                other.stockHistoryType == stockHistoryType) &&
            (identical(other.deliveryType, deliveryType) ||
                other.deliveryType == deliveryType) &&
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
    providerUserId,
    recipientUserId,
    stockHistoryType,
    deliveryType,
    createdAt,
    updatedAt,
    deletedAt,
  );

  /// Create a copy of StockHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StockHistoryImplCopyWith<_$StockHistoryImpl> get copyWith =>
      __$$StockHistoryImplCopyWithImpl<_$StockHistoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StockHistoryImplToJson(this);
  }
}

abstract class _StockHistory implements StockHistory {
  const factory _StockHistory({
    required final int id,
    final int? providerUserId,
    final int? recipientUserId,
    required final StockHistoryType stockHistoryType,
    required final DeliveryType deliveryType,
    required final DateTime createdAt,
    final DateTime? updatedAt,
    final DateTime? deletedAt,
  }) = _$StockHistoryImpl;

  factory _StockHistory.fromJson(Map<String, dynamic> json) =
      _$StockHistoryImpl.fromJson;

  @override
  int get id;
  @override
  int? get providerUserId;
  @override
  int? get recipientUserId;
  @override
  StockHistoryType get stockHistoryType;
  @override
  DeliveryType get deliveryType;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get deletedAt;

  /// Create a copy of StockHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StockHistoryImplCopyWith<_$StockHistoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
