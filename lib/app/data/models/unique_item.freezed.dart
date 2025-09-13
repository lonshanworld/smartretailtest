// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unique_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UniqueItem _$UniqueItemFromJson(Map<String, dynamic> json) {
  return _UniqueItem.fromJson(json);
}

/// @nodoc
mixin _$UniqueItem {
  int get id => throw _privateConstructorUsedError;
  int get itemId => throw _privateConstructorUsedError;
  String? get qrCode => throw _privateConstructorUsedError;
  bool get isSold => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;

  /// Serializes this UniqueItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UniqueItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UniqueItemCopyWith<UniqueItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UniqueItemCopyWith<$Res> {
  factory $UniqueItemCopyWith(
    UniqueItem value,
    $Res Function(UniqueItem) then,
  ) = _$UniqueItemCopyWithImpl<$Res, UniqueItem>;
  @useResult
  $Res call({
    int id,
    int itemId,
    String? qrCode,
    bool isSold,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class _$UniqueItemCopyWithImpl<$Res, $Val extends UniqueItem>
    implements $UniqueItemCopyWith<$Res> {
  _$UniqueItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UniqueItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? qrCode = freezed,
    Object? isSold = null,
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
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as int,
            qrCode: freezed == qrCode
                ? _value.qrCode
                : qrCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            isSold: null == isSold
                ? _value.isSold
                : isSold // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$UniqueItemImplCopyWith<$Res>
    implements $UniqueItemCopyWith<$Res> {
  factory _$$UniqueItemImplCopyWith(
    _$UniqueItemImpl value,
    $Res Function(_$UniqueItemImpl) then,
  ) = __$$UniqueItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int itemId,
    String? qrCode,
    bool isSold,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class __$$UniqueItemImplCopyWithImpl<$Res>
    extends _$UniqueItemCopyWithImpl<$Res, _$UniqueItemImpl>
    implements _$$UniqueItemImplCopyWith<$Res> {
  __$$UniqueItemImplCopyWithImpl(
    _$UniqueItemImpl _value,
    $Res Function(_$UniqueItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UniqueItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? qrCode = freezed,
    Object? isSold = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(
      _$UniqueItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as int,
        qrCode: freezed == qrCode
            ? _value.qrCode
            : qrCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        isSold: null == isSold
            ? _value.isSold
            : isSold // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$UniqueItemImpl implements _UniqueItem {
  const _$UniqueItemImpl({
    required this.id,
    required this.itemId,
    this.qrCode,
    required this.isSold,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory _$UniqueItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$UniqueItemImplFromJson(json);

  @override
  final int id;
  @override
  final int itemId;
  @override
  final String? qrCode;
  @override
  final bool isSold;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? deletedAt;

  @override
  String toString() {
    return 'UniqueItem(id: $id, itemId: $itemId, qrCode: $qrCode, isSold: $isSold, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UniqueItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.qrCode, qrCode) || other.qrCode == qrCode) &&
            (identical(other.isSold, isSold) || other.isSold == isSold) &&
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
    itemId,
    qrCode,
    isSold,
    createdAt,
    updatedAt,
    deletedAt,
  );

  /// Create a copy of UniqueItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UniqueItemImplCopyWith<_$UniqueItemImpl> get copyWith =>
      __$$UniqueItemImplCopyWithImpl<_$UniqueItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UniqueItemImplToJson(this);
  }
}

abstract class _UniqueItem implements UniqueItem {
  const factory _UniqueItem({
    required final int id,
    required final int itemId,
    final String? qrCode,
    required final bool isSold,
    required final DateTime createdAt,
    final DateTime? updatedAt,
    final DateTime? deletedAt,
  }) = _$UniqueItemImpl;

  factory _UniqueItem.fromJson(Map<String, dynamic> json) =
      _$UniqueItemImpl.fromJson;

  @override
  int get id;
  @override
  int get itemId;
  @override
  String? get qrCode;
  @override
  bool get isSold;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get deletedAt;

  /// Create a copy of UniqueItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UniqueItemImplCopyWith<_$UniqueItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
