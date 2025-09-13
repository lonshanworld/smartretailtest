// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'central_warehouse_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CentralWareHouse _$CentralWareHouseFromJson(Map<String, dynamic> json) {
  return _CentralWareHouse.fromJson(json);
}

/// @nodoc
mixin _$CentralWareHouse {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this CentralWareHouse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CentralWareHouse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CentralWareHouseCopyWith<CentralWareHouse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CentralWareHouseCopyWith<$Res> {
  factory $CentralWareHouseCopyWith(
    CentralWareHouse value,
    $Res Function(CentralWareHouse) then,
  ) = _$CentralWareHouseCopyWithImpl<$Res, CentralWareHouse>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$CentralWareHouseCopyWithImpl<$Res, $Val extends CentralWareHouse>
    implements $CentralWareHouseCopyWith<$Res> {
  _$CentralWareHouseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CentralWareHouse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CentralWareHouseImplCopyWith<$Res>
    implements $CentralWareHouseCopyWith<$Res> {
  factory _$$CentralWareHouseImplCopyWith(
    _$CentralWareHouseImpl value,
    $Res Function(_$CentralWareHouseImpl) then,
  ) = __$$CentralWareHouseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$CentralWareHouseImplCopyWithImpl<$Res>
    extends _$CentralWareHouseCopyWithImpl<$Res, _$CentralWareHouseImpl>
    implements _$$CentralWareHouseImplCopyWith<$Res> {
  __$$CentralWareHouseImplCopyWithImpl(
    _$CentralWareHouseImpl _value,
    $Res Function(_$CentralWareHouseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CentralWareHouse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$CentralWareHouseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CentralWareHouseImpl implements _CentralWareHouse {
  const _$CentralWareHouseImpl({required this.id, required this.name});

  factory _$CentralWareHouseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CentralWareHouseImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'CentralWareHouse(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CentralWareHouseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of CentralWareHouse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CentralWareHouseImplCopyWith<_$CentralWareHouseImpl> get copyWith =>
      __$$CentralWareHouseImplCopyWithImpl<_$CentralWareHouseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CentralWareHouseImplToJson(this);
  }
}

abstract class _CentralWareHouse implements CentralWareHouse {
  const factory _CentralWareHouse({
    required final String id,
    required final String name,
  }) = _$CentralWareHouseImpl;

  factory _CentralWareHouse.fromJson(Map<String, dynamic> json) =
      _$CentralWareHouseImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of CentralWareHouse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CentralWareHouseImplCopyWith<_$CentralWareHouseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
