// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ItemDetail _$ItemDetailFromJson(Map<String, dynamic> json) {
  return _ItemDetail.fromJson(json);
}

/// @nodoc
mixin _$ItemDetail {
  int get id => throw _privateConstructorUsedError;
  int get itemId => throw _privateConstructorUsedError;
  double get currentOriginalPrice => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ItemDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemDetailCopyWith<ItemDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemDetailCopyWith<$Res> {
  factory $ItemDetailCopyWith(
    ItemDetail value,
    $Res Function(ItemDetail) then,
  ) = _$ItemDetailCopyWithImpl<$Res, ItemDetail>;
  @useResult
  $Res call({
    int id,
    int itemId,
    double currentOriginalPrice,
    DateTime createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$ItemDetailCopyWithImpl<$Res, $Val extends ItemDetail>
    implements $ItemDetailCopyWith<$Res> {
  _$ItemDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? currentOriginalPrice = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as int,
            currentOriginalPrice: null == currentOriginalPrice
                ? _value.currentOriginalPrice
                : currentOriginalPrice // ignore: cast_nullable_to_non_nullable
                      as double,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemDetailImplCopyWith<$Res>
    implements $ItemDetailCopyWith<$Res> {
  factory _$$ItemDetailImplCopyWith(
    _$ItemDetailImpl value,
    $Res Function(_$ItemDetailImpl) then,
  ) = __$$ItemDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int itemId,
    double currentOriginalPrice,
    DateTime createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$ItemDetailImplCopyWithImpl<$Res>
    extends _$ItemDetailCopyWithImpl<$Res, _$ItemDetailImpl>
    implements _$$ItemDetailImplCopyWith<$Res> {
  __$$ItemDetailImplCopyWithImpl(
    _$ItemDetailImpl _value,
    $Res Function(_$ItemDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? currentOriginalPrice = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$ItemDetailImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as int,
        currentOriginalPrice: null == currentOriginalPrice
            ? _value.currentOriginalPrice
            : currentOriginalPrice // ignore: cast_nullable_to_non_nullable
                  as double,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemDetailImpl implements _ItemDetail {
  const _$ItemDetailImpl({
    required this.id,
    required this.itemId,
    required this.currentOriginalPrice,
    required this.createdAt,
    this.updatedAt,
  });

  factory _$ItemDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemDetailImplFromJson(json);

  @override
  final int id;
  @override
  final int itemId;
  @override
  final double currentOriginalPrice;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ItemDetail(id: $id, itemId: $itemId, currentOriginalPrice: $currentOriginalPrice, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.currentOriginalPrice, currentOriginalPrice) ||
                other.currentOriginalPrice == currentOriginalPrice) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    currentOriginalPrice,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemDetailImplCopyWith<_$ItemDetailImpl> get copyWith =>
      __$$ItemDetailImplCopyWithImpl<_$ItemDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemDetailImplToJson(this);
  }
}

abstract class _ItemDetail implements ItemDetail {
  const factory _ItemDetail({
    required final int id,
    required final int itemId,
    required final double currentOriginalPrice,
    required final DateTime createdAt,
    final DateTime? updatedAt,
  }) = _$ItemDetailImpl;

  factory _ItemDetail.fromJson(Map<String, dynamic> json) =
      _$ItemDetailImpl.fromJson;

  @override
  int get id;
  @override
  int get itemId;
  @override
  double get currentOriginalPrice;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of ItemDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemDetailImplCopyWith<_$ItemDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
