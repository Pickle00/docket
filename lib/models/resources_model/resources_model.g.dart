// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resources_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResourcesModel _$ResourcesModelFromJson(Map<String, dynamic> json) =>
    _ResourcesModel(
      cpu: CpuModel.fromJson(json['cpu'] as Map<String, dynamic>),
      memory: MemoryModel.fromJson(json['memory'] as Map<String, dynamic>),
      disk: DiskModel.fromJson(json['disk'] as Map<String, dynamic>),
      network: NetworkModel.fromJson(json['network'] as Map<String, dynamic>),
      gpu: json['gpu'] == null
          ? null
          : GpuModel.fromJson(json['gpu'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResourcesModelToJson(_ResourcesModel instance) =>
    <String, dynamic>{
      'cpu': instance.cpu,
      'memory': instance.memory,
      'disk': instance.disk,
      'network': instance.network,
      'gpu': instance.gpu,
    };

_CpuModel _$CpuModelFromJson(Map<String, dynamic> json) => _CpuModel(
  load: (json['load'] as num).toDouble(),
  busiestCore: (json['busiestCore'] as num?)?.toDouble(),
  tempC: (json['tempC'] as num?)?.toDouble(),
  clockGhz: (json['clockGhz'] as num?)?.toDouble(),
  powerW: (json['powerW'] as num?)?.toDouble(),
);

Map<String, dynamic> _$CpuModelToJson(_CpuModel instance) => <String, dynamic>{
  'load': instance.load,
  'busiestCore': instance.busiestCore,
  'tempC': instance.tempC,
  'clockGhz': instance.clockGhz,
  'powerW': instance.powerW,
};

_GpuModel _$GpuModelFromJson(Map<String, dynamic> json) => _GpuModel(
  load: (json['load'] as num?)?.toDouble(),
  tempC: (json['tempC'] as num?)?.toDouble(),
  clockGhz: (json['clockGhz'] as num?)?.toDouble(),
  powerW: (json['powerW'] as num?)?.toDouble(),
  fanRpm: (json['fanRpm'] as num?)?.toDouble(),
  memoryUsedGb: (json['memoryUsedGb'] as num?)?.toDouble(),
  memoryTotalGb: (json['memoryTotalGb'] as num?)?.toDouble(),
);

Map<String, dynamic> _$GpuModelToJson(_GpuModel instance) => <String, dynamic>{
  'load': instance.load,
  'tempC': instance.tempC,
  'clockGhz': instance.clockGhz,
  'powerW': instance.powerW,
  'fanRpm': instance.fanRpm,
  'memoryUsedGb': instance.memoryUsedGb,
  'memoryTotalGb': instance.memoryTotalGb,
};

_MemoryModel _$MemoryModelFromJson(Map<String, dynamic> json) => _MemoryModel(
  usedGb: (json['usedGb'] as num).toDouble(),
  totalGb: (json['totalGb'] as num).toDouble(),
  cachedGb: (json['cachedGb'] as num?)?.toDouble() ?? 0,
  freeGb: (json['freeGb'] as num?)?.toDouble() ?? 0,
  apps:
      (json['apps'] as List<dynamic>?)
          ?.map((e) => AppMemoryModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AppMemoryModel>[],
);

Map<String, dynamic> _$MemoryModelToJson(_MemoryModel instance) =>
    <String, dynamic>{
      'usedGb': instance.usedGb,
      'totalGb': instance.totalGb,
      'cachedGb': instance.cachedGb,
      'freeGb': instance.freeGb,
      'apps': instance.apps,
    };

_AppMemoryModel _$AppMemoryModelFromJson(Map<String, dynamic> json) =>
    _AppMemoryModel(
      name: json['name'] as String,
      usedGb: (json['usedGb'] as num).toDouble(),
    );

Map<String, dynamic> _$AppMemoryModelToJson(_AppMemoryModel instance) =>
    <String, dynamic>{'name': instance.name, 'usedGb': instance.usedGb};

_DiskModel _$DiskModelFromJson(Map<String, dynamic> json) => _DiskModel(
  drives:
      (json['drives'] as List<dynamic>?)
          ?.map((e) => DriveModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <DriveModel>[],
  readMbS: (json['readMbS'] as num?)?.toDouble(),
  writeMbS: (json['writeMbS'] as num?)?.toDouble(),
  tempC: (json['tempC'] as num?)?.toDouble(),
);

Map<String, dynamic> _$DiskModelToJson(_DiskModel instance) =>
    <String, dynamic>{
      'drives': instance.drives,
      'readMbS': instance.readMbS,
      'writeMbS': instance.writeMbS,
      'tempC': instance.tempC,
    };

_DriveModel _$DriveModelFromJson(Map<String, dynamic> json) => _DriveModel(
  name: json['name'] as String,
  usedGb: (json['usedGb'] as num).toDouble(),
  totalGb: (json['totalGb'] as num).toDouble(),
);

Map<String, dynamic> _$DriveModelToJson(_DriveModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'usedGb': instance.usedGb,
      'totalGb': instance.totalGb,
    };

_NetworkModel _$NetworkModelFromJson(Map<String, dynamic> json) =>
    _NetworkModel(
      downMbitS: (json['downMbitS'] as num).toDouble(),
      upMbitS: (json['upMbitS'] as num).toDouble(),
      pingMs: (json['pingMs'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$NetworkModelToJson(_NetworkModel instance) =>
    <String, dynamic>{
      'downMbitS': instance.downMbitS,
      'upMbitS': instance.upMbitS,
      'pingMs': instance.pingMs,
    };
