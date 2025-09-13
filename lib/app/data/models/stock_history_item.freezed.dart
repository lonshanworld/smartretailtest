// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_history_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StockHistoryItem _$StockHistoryItemFromJson(Map<String, dynamic> json) {
  return _StockHistoryItem.fromJson(json);
}

/// @nodoc
mixin _$StockHistoryItem {
  int get id => throw _privateConstructorUsedError;
  int get stockHistoryId => throw _privateConstructorUsedError;
  int get stockId => throw _privateConstructorUsedError;
  List<int> get uniqueItemList => throw _privateConstructorUsedError;
  int get count => throw _privateConstructorUsedError;
  double get originalPrice => throw _privateConstructorUsedError;
  double get sellPrice => throw _privateConstructorUsedError;

  /// Serializes this StockHistoryItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StockHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StockHistoryItemCopyWith<StockHistoryItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StockHistoryItemCopyWith<$Res> {
  factory $StockHistoryItemCopyWith(
    StockHistoryItem value,
    $Res Function(StockHistoryItem) then,
  ) = _$StockHistoryItemCopyWithImpl<$Res, StockHistoryItem>;
  @useResult
  $Res call({
    int id,
    int stockHistoryId,
    int stockId,
    List<int> uniqueItemList,
    int count,
    double originalPrice,
    double sellPrice,
  });
}

/// @nodoc
class _$StockHistoryItemCopyWithImpl<$Res, $Val extends StockHistoryItem>
    implements $StockHistoryItemCopyWith<$Res> {
  _$StockHistoryItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StockHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stockHistoryId = null,
    Object? stockId = null,
    Object? uniqueItemList = null,
    Object? count = null,
    Object? originalPrice = null,
    Object? sellPrice = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            stockHistoryId: null == stockHistoryId
                ? _value.stockHistoryId
                : stockHistoryId // ignore: cast_nullable_to_non_nullable
                      as int,
            stockId: null == stockId
                ? _value.stockId
                : stockId // ignore: cast_nullable_to_non_nullable
                      as int,
            uniqueItemList: null == uniqueItemList
                ? _value.uniqueItemList
                : uniqueItemList // ignore: cast_nullable_to_non_nullable
                      as List<int>,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            originalPrice: null == originalPrice
                ? _value.originalPrice
                : originalPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            sellPrice: null == sellPrice
                ? _value.sellPrice
                : sellPrice // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StockHistoryItemImplCopyWith<$Res>
    implements $StockHistoryItemCopyWith<$Res> {
  factory _$$StockHistoryItemImplCopyWith(
    _$StockHistoryItemImpl value,
    $Res Function(_$StockHistoryItemImpl) then,
  ) = __$$StockHistoryItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int stockHistoryId,
    int stockId,
    List<int> uniqueItemList,
    int count,
    double originalPrice,
    double sellPrice,
  });
}

/// @nodoc
class __$$StockHistoryItemImplCopyWithImpl<$Res>
    extends _$StockHistoryItemCopyWithImpl<$Res, _$StockHistoryItemImpl>
    implements _$$StockHistoryItemImplCopyWith<$Res> {
  __$$StockHistoryItemImplCopyWithImpl(
    _$StockHistoryItemImpl _value,
    $Res Function(_$StockHistoryItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StockHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stockHistoryId = null,
    Object? stockId = null,
    Object? uniqueItemList = null,
    Object? count = null,
    Object? originalPrice = null,
    Object? sellPrice = null,
  }) {
    return _then(
      _$StockHistoryItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        stockHistoryId: null == stockHistoryId
            ? _value.stockHistoryId
            : stockHistoryId // ignore: cast_nullable_to_non_nullable
                  as int,
        stockId: null == stockId
            ? _value.stockId
            : stockId // ignore: cast_nullable_to_non_nullable
                  as int,
        uniqueItemList: null == uniqueItemList
            ? _value._uniqueItemList
            : uniqueItemList // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        originalPrice: null == originalPrice
            ? _value.originalPrice
            : originalPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        sellPrice: null == sellPrice
            ? _value.sellPrice
            : sellPrice // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StockHistoryItemImpl implements _StockHistoryItem {
  const _$StockHistoryItemImpl({
    required this.id,
    required this.stockHistoryId,
    required this.stockId,
    required final List<int> uniqueItemList,
    required this.count,
    required this.originalPrice,
    required this.sellPrice,
  }) : _uniqueItemList = uniqueItemList;

  factory _$StockHistoryItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$StockHistoryItemImplFromJson(json);

  @override
  final int id;
  @override
  final int stockHistoryId;
  @override
  final int stockId;
  final List<int> _uniqueItemList;
  @override
  List<int> get uniqueItemList {
    if (_uniqueItemList is EqualUnmodifiableListView) return _uniqueItemList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_uniqueItemList);
  }

  @override
  final int count;
  @override
  final double originalPrice;
  @override
  final double sellPrice;

  @override
  String toString() {
    return 'StockHistoryItem(id: $id, stockHistoryId: $stockHistoryId, stockId: $stockId, uniqueItemList: $uniqueItemList, count: $count, originalPrice: $originalPrice, sellPrice: $sellPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StockHistoryItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.stockHistoryId, stockHistoryId) ||
                other.stockHistoryId == stockHistoryId) &&
            (identical(other.stockId, stockId) || other.stockId == stockId) &&
            const DeepCollectionEquality().equals(
              other._uniqueItemList,
              _uniqueItemList,
            ) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.originalPrice, originalPrice) ||
                other.originalPrice == originalPrice) &&
            (identical(other.sellPrice, sellPrice) ||
                other.sellPrice == sellPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    stockHistoryId,
    stockId,
    const DeepCollectionEquality().hash(_uniqueItemList),
    count,
    originalPrice,
    sellPrice,
  );

  /// Create a copy of StockHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StockHistoryItemImplCopyWith<_$StockHistoryItemImpl> get copyWith =>
      __$$StockHistoryItemImplCopyWithImpl<_$StockHistoryItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StockHistoryItemImplToJson(this);
  }
}

abstract class _StockHistoryItem implements StockHistoryItem {
  const factory _StockHistoryItem({
    required final int id,
    required final int stockHistoryId,
    required final int stockId,
    required final List<int> uniqueItemList,
    required final int count,
    required final double originalPrice,
    required final double sellPrice,
  }) = _$StockHistoryItemImpl;

  factory _StockHistoryItem.fromJson(Map<String, dynamic> json) =
      _$StockHistoryItemImpl.fromJson;

  @override
  int get id;
  @override
  int get stockHistoryId;
  @override
  int get stockId;
  @override
  List<int> get uniqueItemList;
  @override
  int get count;
  @override
  double get originalPrice;
  @override
  double get sellPrice;

  /// Create a copy of StockHistoryItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StockHistoryItemImplCopyWith<_$StockHistoryItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
