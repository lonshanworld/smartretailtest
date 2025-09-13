// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_price_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StockPriceHistory _$StockPriceHistoryFromJson(Map<String, dynamic> json) {
  return _StockPriceHistory.fromJson(json);
}

/// @nodoc
mixin _$StockPriceHistory {
  int get id => throw _privateConstructorUsedError;
  int get stockId => throw _privateConstructorUsedError;
  double get timeProfitPrice => throw _privateConstructorUsedError;
  double get timeTaxRate => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;

  /// Serializes this StockPriceHistory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StockPriceHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StockPriceHistoryCopyWith<StockPriceHistory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockPriceHistoryCopyWith<$Res> {
  factory $StockPriceHistoryCopyWith(
    StockPriceHistory value,
    $Res Function(StockPriceHistory) then,
  ) = _$StockPriceHistoryCopyWithImpl<$Res, StockPriceHistory>;
  @useResult
  $Res call({
    int id,
    int stockId,
    double timeProfitPrice,
    double timeTaxRate,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class _$StockPriceHistoryCopyWithImpl<$Res, $Val extends StockPriceHistory>
    implements $StockPriceHistoryCopyWith<$Res> {
  _$StockPriceHistoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StockPriceHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stockId = null,
    Object? timeProfitPrice = null,
    Object? timeTaxRate = null,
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
            stockId: null == stockId
                ? _value.stockId
                : stockId // ignore: cast_nullable_to_non_nullable
                      as int,
            timeProfitPrice: null == timeProfitPrice
                ? _value.timeProfitPrice
                : timeProfitPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            timeTaxRate: null == timeTaxRate
                ? _value.timeTaxRate
                : timeTaxRate // ignore: cast_nullable_to_non_nullable
                      as double,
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
abstract class _$$StockPriceHistoryImplCopyWith<$Res>
    implements $StockPriceHistoryCopyWith<$Res> {
  factory _$$StockPriceHistoryImplCopyWith(
    _$StockPriceHistoryImpl value,
    $Res Function(_$StockPriceHistoryImpl) then,
  ) = __$$StockPriceHistoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int stockId,
    double timeProfitPrice,
    double timeTaxRate,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class __$$StockPriceHistoryImplCopyWithImpl<$Res>
    extends _$StockPriceHistoryCopyWithImpl<$Res, _$StockPriceHistoryImpl>
    implements _$$StockPriceHistoryImplCopyWith<$Res> {
  __$$StockPriceHistoryImplCopyWithImpl(
    _$StockPriceHistoryImpl _value,
    $Res Function(_$StockPriceHistoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockPriceHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stockId = null,
    Object? timeProfitPrice = null,
    Object? timeTaxRate = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(
      _$StockPriceHistoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        stockId: null == stockId
            ? _value.stockId
            : stockId // ignore: cast_nullable_to_non_nullable
                  as int,
        timeProfitPrice: null == timeProfitPrice
            ? _value.timeProfitPrice
            : timeProfitPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        timeTaxRate: null == timeTaxRate
            ? _value.timeTaxRate
            : timeTaxRate // ignore: cast_nullable_to_non_nullable
                  as double,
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
class _$StockPriceHistoryImpl implements _StockPriceHistory {
  const _$StockPriceHistoryImpl({
    required this.id,
    required this.stockId,
    required this.timeProfitPrice,
    required this.timeTaxRate,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory _$StockPriceHistoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$StockPriceHistoryImplFromJson(json);

  @override
  final int id;
  @override
  final int stockId;
  @override
  final double timeProfitPrice;
  @override
  final double timeTaxRate;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? deletedAt;

  @override
  String toString() {
    return 'StockPriceHistory(id: $id, stockId: $stockId, timeProfitPrice: $timeProfitPrice, timeTaxRate: $timeTaxRate, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockPriceHistoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.stockId, stockId) || other.stockId == stockId) &&
            (identical(other.timeProfitPrice, timeProfitPrice) ||
                other.timeProfitPrice == timeProfitPrice) &&
            (identical(other.timeTaxRate, timeTaxRate) ||
                other.timeTaxRate == timeTaxRate) &&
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
    stockId,
    timeProfitPrice,
    timeTaxRate,
    createdAt,
    updatedAt,
    deletedAt,
  );

  /// Create a copy of StockPriceHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StockPriceHistoryImplCopyWith<_$StockPriceHistoryImpl> get copyWith =>
      __$$StockPriceHistoryImplCopyWithImpl<_$StockPriceHistoryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StockPriceHistoryImplToJson(this);
  }
}

abstract class _StockPriceHistory implements StockPriceHistory {
  const factory _StockPriceHistory({
    required final int id,
    required final int stockId,
    required final double timeProfitPrice,
    required final double timeTaxRate,
    required final DateTime createdAt,
    final DateTime? updatedAt,
    final DateTime? deletedAt,
  }) = _$StockPriceHistoryImpl;

  factory _StockPriceHistory.fromJson(Map<String, dynamic> json) =
      _$StockPriceHistoryImpl.fromJson;

  @override
  int get id;
  @override
  int get stockId;
  @override
  double get timeProfitPrice;
  @override
  double get timeTaxRate;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get deletedAt;

  /// Create a copy of StockPriceHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StockPriceHistoryImplCopyWith<_$StockPriceHistoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
