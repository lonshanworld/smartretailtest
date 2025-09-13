// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promotion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Promotion _$PromotionFromJson(Map<String, dynamic> json) {
  return _Promotion.fromJson(json);
}

/// @nodoc
mixin _$Promotion {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  PromotionType get promotionType => throw _privateConstructorUsedError;
  PromotionLevel get promotionLevel => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  int? get minItemCount => throw _privateConstructorUsedError;
  double? get minPriceAmount => throw _privateConstructorUsedError;
  int? get maxItemCount => throw _privateConstructorUsedError;
  double? get maxPriceAmount => throw _privateConstructorUsedError;
  DateTime get startTime => throw _privateConstructorUsedError;
  DateTime get endTime => throw _privateConstructorUsedError;
  PromotionStatus get activeStatus => throw _privateConstructorUsedError;
  int? get couponId => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;

  /// Serializes this Promotion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Promotion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PromotionCopyWith<Promotion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PromotionCopyWith<$Res> {
  factory $PromotionCopyWith(Promotion value, $Res Function(Promotion) then) =
      _$PromotionCopyWithImpl<$Res, Promotion>;
  @useResult
  $Res call({
    int id,
    String title,
    String? description,
    PromotionType promotionType,
    PromotionLevel promotionLevel,
    double value,
    int? minItemCount,
    double? minPriceAmount,
    int? maxItemCount,
    double? maxPriceAmount,
    DateTime startTime,
    DateTime endTime,
    PromotionStatus activeStatus,
    int? couponId,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class _$PromotionCopyWithImpl<$Res, $Val extends Promotion>
    implements $PromotionCopyWith<$Res> {
  _$PromotionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Promotion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? promotionType = null,
    Object? promotionLevel = null,
    Object? value = null,
    Object? minItemCount = freezed,
    Object? minPriceAmount = freezed,
    Object? maxItemCount = freezed,
    Object? maxPriceAmount = freezed,
    Object? startTime = null,
    Object? endTime = null,
    Object? activeStatus = null,
    Object? couponId = freezed,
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
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            promotionType: null == promotionType
                ? _value.promotionType
                : promotionType // ignore: cast_nullable_to_non_nullable
                      as PromotionType,
            promotionLevel: null == promotionLevel
                ? _value.promotionLevel
                : promotionLevel // ignore: cast_nullable_to_non_nullable
                      as PromotionLevel,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            minItemCount: freezed == minItemCount
                ? _value.minItemCount
                : minItemCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            minPriceAmount: freezed == minPriceAmount
                ? _value.minPriceAmount
                : minPriceAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            maxItemCount: freezed == maxItemCount
                ? _value.maxItemCount
                : maxItemCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            maxPriceAmount: freezed == maxPriceAmount
                ? _value.maxPriceAmount
                : maxPriceAmount // ignore: cast_nullable_to_non_nullable
                      as double?,
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endTime: null == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            activeStatus: null == activeStatus
                ? _value.activeStatus
                : activeStatus // ignore: cast_nullable_to_non_nullable
                      as PromotionStatus,
            couponId: freezed == couponId
                ? _value.couponId
                : couponId // ignore: cast_nullable_to_non_nullable
                      as int?,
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
abstract class _$$PromotionImplCopyWith<$Res>
    implements $PromotionCopyWith<$Res> {
  factory _$$PromotionImplCopyWith(
    _$PromotionImpl value,
    $Res Function(_$PromotionImpl) then,
  ) = __$$PromotionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String? description,
    PromotionType promotionType,
    PromotionLevel promotionLevel,
    double value,
    int? minItemCount,
    double? minPriceAmount,
    int? maxItemCount,
    double? maxPriceAmount,
    DateTime startTime,
    DateTime endTime,
    PromotionStatus activeStatus,
    int? couponId,
    DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  });
}

/// @nodoc
class __$$PromotionImplCopyWithImpl<$Res>
    extends _$PromotionCopyWithImpl<$Res, _$PromotionImpl>
    implements _$$PromotionImplCopyWith<$Res> {
  __$$PromotionImplCopyWithImpl(
    _$PromotionImpl _value,
    $Res Function(_$PromotionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Promotion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? promotionType = null,
    Object? promotionLevel = null,
    Object? value = null,
    Object? minItemCount = freezed,
    Object? minPriceAmount = freezed,
    Object? maxItemCount = freezed,
    Object? maxPriceAmount = freezed,
    Object? startTime = null,
    Object? endTime = null,
    Object? activeStatus = null,
    Object? couponId = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(
      _$PromotionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        promotionType: null == promotionType
            ? _value.promotionType
            : promotionType // ignore: cast_nullable_to_non_nullable
                  as PromotionType,
        promotionLevel: null == promotionLevel
            ? _value.promotionLevel
            : promotionLevel // ignore: cast_nullable_to_non_nullable
                  as PromotionLevel,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        minItemCount: freezed == minItemCount
            ? _value.minItemCount
            : minItemCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        minPriceAmount: freezed == minPriceAmount
            ? _value.minPriceAmount
            : minPriceAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        maxItemCount: freezed == maxItemCount
            ? _value.maxItemCount
            : maxItemCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        maxPriceAmount: freezed == maxPriceAmount
            ? _value.maxPriceAmount
            : maxPriceAmount // ignore: cast_nullable_to_non_nullable
                  as double?,
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endTime: null == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        activeStatus: null == activeStatus
            ? _value.activeStatus
            : activeStatus // ignore: cast_nullable_to_non_nullable
                  as PromotionStatus,
        couponId: freezed == couponId
            ? _value.couponId
            : couponId // ignore: cast_nullable_to_non_nullable
                  as int?,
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
class _$PromotionImpl implements _Promotion {
  const _$PromotionImpl({
    required this.id,
    required this.title,
    this.description,
    required this.promotionType,
    required this.promotionLevel,
    required this.value,
    this.minItemCount,
    this.minPriceAmount,
    this.maxItemCount,
    this.maxPriceAmount,
    required this.startTime,
    required this.endTime,
    this.activeStatus = PromotionStatus.inactive,
    this.couponId,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory _$PromotionImpl.fromJson(Map<String, dynamic> json) =>
      _$$PromotionImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String? description;
  @override
  final PromotionType promotionType;
  @override
  final PromotionLevel promotionLevel;
  @override
  final double value;
  @override
  final int? minItemCount;
  @override
  final double? minPriceAmount;
  @override
  final int? maxItemCount;
  @override
  final double? maxPriceAmount;
  @override
  final DateTime startTime;
  @override
  final DateTime endTime;
  @override
  @JsonKey()
  final PromotionStatus activeStatus;
  @override
  final int? couponId;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? deletedAt;

  @override
  String toString() {
    return 'Promotion(id: $id, title: $title, description: $description, promotionType: $promotionType, promotionLevel: $promotionLevel, value: $value, minItemCount: $minItemCount, minPriceAmount: $minPriceAmount, maxItemCount: $maxItemCount, maxPriceAmount: $maxPriceAmount, startTime: $startTime, endTime: $endTime, activeStatus: $activeStatus, couponId: $couponId, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PromotionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.promotionType, promotionType) ||
                other.promotionType == promotionType) &&
            (identical(other.promotionLevel, promotionLevel) ||
                other.promotionLevel == promotionLevel) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.minItemCount, minItemCount) ||
                other.minItemCount == minItemCount) &&
            (identical(other.minPriceAmount, minPriceAmount) ||
                other.minPriceAmount == minPriceAmount) &&
            (identical(other.maxItemCount, maxItemCount) ||
                other.maxItemCount == maxItemCount) &&
            (identical(other.maxPriceAmount, maxPriceAmount) ||
                other.maxPriceAmount == maxPriceAmount) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.activeStatus, activeStatus) ||
                other.activeStatus == activeStatus) &&
            (identical(other.couponId, couponId) ||
                other.couponId == couponId) &&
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
    title,
    description,
    promotionType,
    promotionLevel,
    value,
    minItemCount,
    minPriceAmount,
    maxItemCount,
    maxPriceAmount,
    startTime,
    endTime,
    activeStatus,
    couponId,
    createdAt,
    updatedAt,
    deletedAt,
  );

  /// Create a copy of Promotion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PromotionImplCopyWith<_$PromotionImpl> get copyWith =>
      __$$PromotionImplCopyWithImpl<_$PromotionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PromotionImplToJson(this);
  }
}

abstract class _Promotion implements Promotion {
  const factory _Promotion({
    required final int id,
    required final String title,
    final String? description,
    required final PromotionType promotionType,
    required final PromotionLevel promotionLevel,
    required final double value,
    final int? minItemCount,
    final double? minPriceAmount,
    final int? maxItemCount,
    final double? maxPriceAmount,
    required final DateTime startTime,
    required final DateTime endTime,
    final PromotionStatus activeStatus,
    final int? couponId,
    required final DateTime createdAt,
    final DateTime? updatedAt,
    final DateTime? deletedAt,
  }) = _$PromotionImpl;

  factory _Promotion.fromJson(Map<String, dynamic> json) =
      _$PromotionImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String? get description;
  @override
  PromotionType get promotionType;
  @override
  PromotionLevel get promotionLevel;
  @override
  double get value;
  @override
  int? get minItemCount;
  @override
  double? get minPriceAmount;
  @override
  int? get maxItemCount;
  @override
  double? get maxPriceAmount;
  @override
  DateTime get startTime;
  @override
  DateTime get endTime;
  @override
  PromotionStatus get activeStatus;
  @override
  int? get couponId;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get deletedAt;

  /// Create a copy of Promotion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PromotionImplCopyWith<_$PromotionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
