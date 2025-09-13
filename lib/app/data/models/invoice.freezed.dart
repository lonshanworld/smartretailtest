// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Invoice _$InvoiceFromJson(Map<String, dynamic> json) {
  return _Invoice.fromJson(json);
}

/// @nodoc
mixin _$Invoice {
  int get id => throw _privateConstructorUsedError;
  int get stockHistoryId => throw _privateConstructorUsedError;
  List<int> get promotionIdList => throw _privateConstructorUsedError;
  int get deliId => throw _privateConstructorUsedError;
  int get transactionId => throw _privateConstructorUsedError;
  double get itemTotalPrice => throw _privateConstructorUsedError;
  double get shopTaxPrice => throw _privateConstructorUsedError;
  double get grandTotal => throw _privateConstructorUsedError;
  double get deliPrice => throw _privateConstructorUsedError;
  double get appliedPromotionPrice => throw _privateConstructorUsedError;
  double get additionalPromotionPrice => throw _privateConstructorUsedError;
  double get finalTotal => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceCopyWith<Invoice> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceCopyWith<$Res> {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) then) =
      _$InvoiceCopyWithImpl<$Res, Invoice>;
  @useResult
  $Res call({
    int id,
    int stockHistoryId,
    List<int> promotionIdList,
    int deliId,
    int transactionId,
    double itemTotalPrice,
    double shopTaxPrice,
    double grandTotal,
    double deliPrice,
    double appliedPromotionPrice,
    double additionalPromotionPrice,
    double finalTotal,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class _$InvoiceCopyWithImpl<$Res, $Val extends Invoice>
    implements $InvoiceCopyWith<$Res> {
  _$InvoiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stockHistoryId = null,
    Object? promotionIdList = null,
    Object? deliId = null,
    Object? transactionId = null,
    Object? itemTotalPrice = null,
    Object? shopTaxPrice = null,
    Object? grandTotal = null,
    Object? deliPrice = null,
    Object? appliedPromotionPrice = null,
    Object? additionalPromotionPrice = null,
    Object? finalTotal = null,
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
            stockHistoryId: null == stockHistoryId
                ? _value.stockHistoryId
                : stockHistoryId // ignore: cast_nullable_to_non_nullable
                      as int,
            promotionIdList: null == promotionIdList
                ? _value.promotionIdList
                : promotionIdList // ignore: cast_nullable_to_non_nullable
                      as List<int>,
            deliId: null == deliId
                ? _value.deliId
                : deliId // ignore: cast_nullable_to_non_nullable
                      as int,
            transactionId: null == transactionId
                ? _value.transactionId
                : transactionId // ignore: cast_nullable_to_non_nullable
                      as int,
            itemTotalPrice: null == itemTotalPrice
                ? _value.itemTotalPrice
                : itemTotalPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            shopTaxPrice: null == shopTaxPrice
                ? _value.shopTaxPrice
                : shopTaxPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            grandTotal: null == grandTotal
                ? _value.grandTotal
                : grandTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            deliPrice: null == deliPrice
                ? _value.deliPrice
                : deliPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            appliedPromotionPrice: null == appliedPromotionPrice
                ? _value.appliedPromotionPrice
                : appliedPromotionPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            additionalPromotionPrice: null == additionalPromotionPrice
                ? _value.additionalPromotionPrice
                : additionalPromotionPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            finalTotal: null == finalTotal
                ? _value.finalTotal
                : finalTotal // ignore: cast_nullable_to_non_nullable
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
abstract class _$$InvoiceImplCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$$InvoiceImplCopyWith(
    _$InvoiceImpl value,
    $Res Function(_$InvoiceImpl) then,
  ) = __$$InvoiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int stockHistoryId,
    List<int> promotionIdList,
    int deliId,
    int transactionId,
    double itemTotalPrice,
    double shopTaxPrice,
    double grandTotal,
    double deliPrice,
    double appliedPromotionPrice,
    double additionalPromotionPrice,
    double finalTotal,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class __$$InvoiceImplCopyWithImpl<$Res>
    extends _$InvoiceCopyWithImpl<$Res, _$InvoiceImpl>
    implements _$$InvoiceImplCopyWith<$Res> {
  __$$InvoiceImplCopyWithImpl(
    _$InvoiceImpl _value,
    $Res Function(_$InvoiceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stockHistoryId = null,
    Object? promotionIdList = null,
    Object? deliId = null,
    Object? transactionId = null,
    Object? itemTotalPrice = null,
    Object? shopTaxPrice = null,
    Object? grandTotal = null,
    Object? deliPrice = null,
    Object? appliedPromotionPrice = null,
    Object? additionalPromotionPrice = null,
    Object? finalTotal = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(
      _$InvoiceImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        stockHistoryId: null == stockHistoryId
            ? _value.stockHistoryId
            : stockHistoryId // ignore: cast_nullable_to_non_nullable
                  as int,
        promotionIdList: null == promotionIdList
            ? _value._promotionIdList
            : promotionIdList // ignore: cast_nullable_to_non_nullable
                  as List<int>,
        deliId: null == deliId
            ? _value.deliId
            : deliId // ignore: cast_nullable_to_non_nullable
                  as int,
        transactionId: null == transactionId
            ? _value.transactionId
            : transactionId // ignore: cast_nullable_to_non_nullable
                  as int,
        itemTotalPrice: null == itemTotalPrice
            ? _value.itemTotalPrice
            : itemTotalPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        shopTaxPrice: null == shopTaxPrice
            ? _value.shopTaxPrice
            : shopTaxPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        grandTotal: null == grandTotal
            ? _value.grandTotal
            : grandTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        deliPrice: null == deliPrice
            ? _value.deliPrice
            : deliPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        appliedPromotionPrice: null == appliedPromotionPrice
            ? _value.appliedPromotionPrice
            : appliedPromotionPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        additionalPromotionPrice: null == additionalPromotionPrice
            ? _value.additionalPromotionPrice
            : additionalPromotionPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        finalTotal: null == finalTotal
            ? _value.finalTotal
            : finalTotal // ignore: cast_nullable_to_non_nullable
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
class _$InvoiceImpl implements _Invoice {
  const _$InvoiceImpl({
    required this.id,
    required this.stockHistoryId,
    required final List<int> promotionIdList,
    required this.deliId,
    required this.transactionId,
    required this.itemTotalPrice,
    required this.shopTaxPrice,
    required this.grandTotal,
    required this.deliPrice,
    required this.appliedPromotionPrice,
    required this.additionalPromotionPrice,
    required this.finalTotal,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  }) : _promotionIdList = promotionIdList;

  factory _$InvoiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceImplFromJson(json);

  @override
  final int id;
  @override
  final int stockHistoryId;
  final List<int> _promotionIdList;
  @override
  List<int> get promotionIdList {
    if (_promotionIdList is EqualUnmodifiableListView) return _promotionIdList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_promotionIdList);
  }

  @override
  final int deliId;
  @override
  final int transactionId;
  @override
  final double itemTotalPrice;
  @override
  final double shopTaxPrice;
  @override
  final double grandTotal;
  @override
  final double deliPrice;
  @override
  final double appliedPromotionPrice;
  @override
  final double additionalPromotionPrice;
  @override
  final double finalTotal;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? deletedAt;

  @override
  String toString() {
    return 'Invoice(id: $id, stockHistoryId: $stockHistoryId, promotionIdList: $promotionIdList, deliId: $deliId, transactionId: $transactionId, itemTotalPrice: $itemTotalPrice, shopTaxPrice: $shopTaxPrice, grandTotal: $grandTotal, deliPrice: $deliPrice, appliedPromotionPrice: $appliedPromotionPrice, additionalPromotionPrice: $additionalPromotionPrice, finalTotal: $finalTotal, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.stockHistoryId, stockHistoryId) ||
                other.stockHistoryId == stockHistoryId) &&
            const DeepCollectionEquality().equals(
              other._promotionIdList,
              _promotionIdList,
            ) &&
            (identical(other.deliId, deliId) || other.deliId == deliId) &&
            (identical(other.transactionId, transactionId) ||
                other.transactionId == transactionId) &&
            (identical(other.itemTotalPrice, itemTotalPrice) ||
                other.itemTotalPrice == itemTotalPrice) &&
            (identical(other.shopTaxPrice, shopTaxPrice) ||
                other.shopTaxPrice == shopTaxPrice) &&
            (identical(other.grandTotal, grandTotal) ||
                other.grandTotal == grandTotal) &&
            (identical(other.deliPrice, deliPrice) ||
                other.deliPrice == deliPrice) &&
            (identical(other.appliedPromotionPrice, appliedPromotionPrice) ||
                other.appliedPromotionPrice == appliedPromotionPrice) &&
            (identical(
                  other.additionalPromotionPrice,
                  additionalPromotionPrice,
                ) ||
                other.additionalPromotionPrice == additionalPromotionPrice) &&
            (identical(other.finalTotal, finalTotal) ||
                other.finalTotal == finalTotal) &&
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
    stockHistoryId,
    const DeepCollectionEquality().hash(_promotionIdList),
    deliId,
    transactionId,
    itemTotalPrice,
    shopTaxPrice,
    grandTotal,
    deliPrice,
    appliedPromotionPrice,
    additionalPromotionPrice,
    finalTotal,
    createdAt,
    updatedAt,
    deletedAt,
  );

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      __$$InvoiceImplCopyWithImpl<_$InvoiceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceImplToJson(this);
  }
}

abstract class _Invoice implements Invoice {
  const factory _Invoice({
    required final int id,
    required final int stockHistoryId,
    required final List<int> promotionIdList,
    required final int deliId,
    required final int transactionId,
    required final double itemTotalPrice,
    required final double shopTaxPrice,
    required final double grandTotal,
    required final double deliPrice,
    required final double appliedPromotionPrice,
    required final double additionalPromotionPrice,
    required final double finalTotal,
    required final DateTime createdAt,
    final DateTime? updatedAt,
    final DateTime? deletedAt,
  }) = _$InvoiceImpl;

  factory _Invoice.fromJson(Map<String, dynamic> json) = _$InvoiceImpl.fromJson;

  @override
  int get id;
  @override
  int get stockHistoryId;
  @override
  List<int> get promotionIdList;
  @override
  int get deliId;
  @override
  int get transactionId;
  @override
  double get itemTotalPrice;
  @override
  double get shopTaxPrice;
  @override
  double get grandTotal;
  @override
  double get deliPrice;
  @override
  double get appliedPromotionPrice;
  @override
  double get additionalPromotionPrice;
  @override
  double get finalTotal;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get deletedAt;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
