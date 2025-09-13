import 'package:freezed_annotation/freezed_annotation.dart';

part 'central_warehouse_model.freezed.dart';
part 'central_warehouse_model.g.dart';

@freezed
class CentralWareHouse with _$CentralWareHouse {
  const factory CentralWareHouse({
    required String id,
    required String name,
  }) = _CentralWareHouse;

  factory CentralWareHouse.fromJson(Map<String, dynamic> json) =>
      _$CentralWareHouseFromJson(json);
}
