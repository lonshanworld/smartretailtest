// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supplier_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SupplierItem _$SupplierItemFromJson(Map<String, dynamic> json) {
  return _SupplierItem.fromJson(json);
}

/// @nodoc
mixin _$SupplierItem {
  int get id => throw _privateConstructorUsedError;
  int get supplierId => throw _privateConstructorUsedError;
  int get itemId => throw _privateConstructorUsedError;

  /// Serializes this SupplierItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupplierItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupplierItemCopyWith<SupplierItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupplierItemCopyWith<$Res> {
  factory $SupplierItemCopyWith(
    SupplierItem value,
    $Res Function(SupplierItem) then,
  ) = _$SupplierItemCopyWithImpl<$Res, SupplierItem>;
  @useResult
  $Res call({int id, int supplierId, int itemId});
}

/// @nodoc
class _$SupplierItemCopyWithImpl<$Res, $Val extends SupplierItem>
    implements $SupplierItemCopyWith<$Res> {
  _$SupplierItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupplierItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? supplierId = null,
    Object? itemId = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            supplierId: null == supplierId
                ? _value.supplierId
                : supplierId // ignore: cast_nullable_to_non_nullable
                      as int,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SupplierItemImplCopyWith<$Res>
    implements $SupplierItemCopyWith<$Res> {
  factory _$$SupplierItemImplCopyWith(
    _$SupplierItemImpl value,
    $Res Function(_$SupplierItemImpl) then,
  ) = __$$SupplierItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, int supplierId, int itemId});
}

/// @nodoc
class __$$SupplierItemImplCopyWithImpl<$Res>
    extends _$SupplierItemCopyWithImpl<$Res, _$SupplierItemImpl>
    implements _$$SupplierItemImplCopyWith<$Res> {
  __$$SupplierItemImplCopyWithImpl(
    _$SupplierItemImpl _value,
    $Res Function(_$SupplierItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupplierItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? supplierId = null,
    Object? itemId = null,
  }) {
    return _then(
      _$SupplierItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        supplierId: null == supplierId
            ? _value.supplierId
            : supplierId // ignore: cast_nullable_to_non_nullable
                  as int,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SupplierItemImpl implements _SupplierItem {
  const _$SupplierItemImpl({
    required this.id,
    required this.supplierId,
    required this.itemId,
  });

  factory _$SupplierItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupplierItemImplFromJson(json);

  @override
  final int id;
  @override
  final int supplierId;
  @override
  final int itemId;

  @override
  String toString() {
    return 'SupplierItem(id: $id, supplierId: $supplierId, itemId: $itemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupplierItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.supplierId, supplierId) ||
                other.supplierId == supplierId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, supplierId, itemId);

  /// Create a copy of SupplierItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupplierItemImplCopyWith<_$SupplierItemImpl> get copyWith =>
      __$$SupplierItemImplCopyWithImpl<_$SupplierItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupplierItemImplToJson(this);
  }
}

abstract class _SupplierItem implements SupplierItem {
  const factory _SupplierItem({
    required final int id,
    required final int supplierId,
    required final int itemId,
  }) = _$SupplierItemImpl;

  factory _SupplierItem.fromJson(Map<String, dynamic> json) =
      _$SupplierItemImpl.fromJson;

  @override
  int get id;
  @override
  int get supplierId;
  @override
  int get itemId;

  /// Create a copy of SupplierItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupplierItemImplCopyWith<_$SupplierItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
