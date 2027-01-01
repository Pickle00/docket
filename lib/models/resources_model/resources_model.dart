import 'package:freezed_annotation/freezed_annotation.dart';

part 'resources_model.freezed.dart';
part 'resources_model.g.dart';

/// How hard the PC is working at one moment. Null means the PC cannot provide
/// that reading. Loads are percentages, sizes are in units of 1024.
@freezed
abstract class ResourcesModel with _$ResourcesModel {
  const factory ResourcesModel({
    required CpuModel cpu,
    required MemoryModel memory,
    required DiskModel disk,
    required NetworkModel network,
    GpuModel? gpu,
  }) = _ResourcesModel;

  factory ResourcesModel.fromJson(Map<String, dynamic> json) =>
      _$ResourcesModelFromJson(json);
}

@freezed
abstract class CpuModel with _$CpuModel {
  const factory CpuModel({
    required double load,
    double? busiestCore,
    double? tempC,
    double? clockGhz,
    double? powerW,
  }) = _CpuModel;

  factory CpuModel.fromJson(Map<String, dynamic> json) =>
      _$CpuModelFromJson(json);
}

@freezed
abstract class GpuModel with _$GpuModel {
  const factory GpuModel({
    double? load,
    double? tempC,
    double? clockGhz,
    double? powerW,
    double? fanRpm,
    double? memoryUsedGb,
    double? memoryTotalGb,
  }) = _GpuModel;

  factory GpuModel.fromJson(Map<String, dynamic> json) =>
      _$GpuModelFromJson(json);
}

@freezed
abstract class MemoryModel with _$MemoryModel {
  const factory MemoryModel({
    required double usedGb,
    required double totalGb,
    @Default(0) double cachedGb,
    @Default(0) double freeGb,
    @Default(<AppMemoryModel>[]) List<AppMemoryModel> apps,
  }) = _MemoryModel;

  factory MemoryModel.fromJson(Map<String, dynamic> json) =>
      _$MemoryModelFromJson(json);
}

/// One of the programs that use the most memory.
@freezed
abstract class AppMemoryModel with _$AppMemoryModel {
  const factory AppMemoryModel({required String name, required double usedGb}) =
      _AppMemoryModel;

  factory AppMemoryModel.fromJson(Map<String, dynamic> json) =>
      _$AppMemoryModelFromJson(json);
}

@freezed
abstract class DiskModel with _$DiskModel {
  const factory DiskModel({
    @Default(<DriveModel>[]) List<DriveModel> drives,
    double? readMbS,
    double? writeMbS,
    double? tempC,
  }) = _DiskModel;

  factory DiskModel.fromJson(Map<String, dynamic> json) =>
      _$DiskModelFromJson(json);
}

@freezed
abstract class DriveModel with _$DriveModel {
  const factory DriveModel({
    required String name,
    required double usedGb,
    required double totalGb,
  }) = _DriveModel;

  factory DriveModel.fromJson(Map<String, dynamic> json) =>
      _$DriveModelFromJson(json);
}

/// The ping is to the router, so nothing leaves the home network for it.
@freezed
abstract class NetworkModel with _$NetworkModel {
  const factory NetworkModel({
    required double downMbitS,
    required double upMbitS,
    double? pingMs,
  }) = _NetworkModel;

  factory NetworkModel.fromJson(Map<String, dynamic> json) =>
      _$NetworkModelFromJson(json);
}
