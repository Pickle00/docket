import 'dart:math';

import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:flutter/painting.dart';

/// Shown for a reading that the PC cannot provide.
const String missing = '–';

const double _highTemp = 85;

enum PcResource {
  cpu('CPU'),
  gpu('GPU'),
  memory('Memory'),
  disk('Disk');

  const PcResource(this.label);

  final String label;
}

Color resourceColor(PcResource resource, DeskColors colors) =>
    switch (resource) {
      PcResource.cpu => colors.cpu,
      PcResource.gpu => colors.gpu,
      PcResource.memory => colors.memory,
      PcResource.disk => colors.disk,
    };

/// How busy or full it is, in percent.
double? resourceLoad(PcResource resource, ResourcesModel? pc) =>
    switch (resource) {
      PcResource.cpu => pc?.cpu.load,
      PcResource.gpu => pc?.gpu?.load,
      PcResource.memory =>
        pc == null ? null : _share(pc.memory.usedGb, pc.memory.totalGb),
      PcResource.disk =>
        pc == null ? null : _share(diskUsedGb(pc.disk), diskTotalGb(pc.disk)),
    }?.clamp(0, 100).toDouble();

double? resourceTemp(PcResource resource, ResourcesModel? pc) =>
    switch (resource) {
      PcResource.cpu => pc?.cpu.tempC,
      PcResource.gpu => pc?.gpu?.tempC,
      PcResource.memory => null,
      PcResource.disk => pc?.disk.tempC,
    };

bool isHot(double? tempC) => (tempC ?? 0) > _highTemp;

/// The short text next to a name, such as "61 °C" or "18.6 GB".
String resourceDetail(PcResource resource, ResourcesModel? pc) =>
    switch (resource) {
      PcResource.cpu ||
      PcResource.gpu => formatTemp(resourceTemp(resource, pc)),
      PcResource.memory => formatSize(pc?.memory.usedGb),
      PcResource.disk => formatSize(pc == null ? null : diskUsedGb(pc.disk)),
    };

String resourceLongDetail(PcResource resource, ResourcesModel? pc) =>
    switch (resource) {
      PcResource.cpu || PcResource.gpu => resourceDetail(resource, pc),
      PcResource.memory => formatPart(pc?.memory.usedGb, pc?.memory.totalGb),
      PcResource.disk =>
        pc == null
            ? missing
            : formatPart(diskUsedGb(pc.disk), diskTotalGb(pc.disk)),
    };

double diskUsedGb(DiskModel disk) =>
    disk.drives.fold(0, (sum, drive) => sum + drive.usedGb);

double diskTotalGb(DiskModel disk) =>
    disk.drives.fold(0, (sum, drive) => sum + drive.totalGb);

double? _share(double part, double whole) =>
    whole > 0 ? part / whole * 100 : null;

typedef GraphPoint = ({Duration at, double value});

/// One reading over the last minute, without the moments it was missing.
List<GraphPoint> graphPoints(
  List<ReadingModel> history,
  double? Function(ResourcesModel pc) read,
) => [
  for (final reading in history)
    if (read(reading.resources) case final value?)
      (at: reading.at, value: value),
];

double peakOf(List<GraphPoint> points) =>
    points.fold(0, (highest, point) => max(highest, point.value));

String formatPercent(double? value) =>
    value == null ? missing : '${value.round()}%';

String formatTemp(double? celsius) =>
    celsius == null ? missing : '${celsius.round()} °C';

String formatClock(double? ghz) =>
    ghz == null ? missing : '${ghz.toStringAsFixed(2)} GHz';

String formatPower(double? watts) =>
    watts == null ? missing : '${watts.round()} W';

String formatFan(double? rpm) {
  if (rpm == null) return missing;
  final text = '${rpm.round()}';
  final split = max(0, text.length - 3);
  return split == 0
      ? '$text rpm'
      : '${text.substring(0, split)},${text.substring(split)} rpm';
}

String formatDiskSpeed(double? mbPerSecond) =>
    mbPerSecond == null ? missing : '${_short(mbPerSecond)} MB/s';

/// Megabits per second without the unit.
String formatNetworkSpeed(double? megabits) =>
    megabits == null ? missing : _short(megabits);

String formatPing(double? milliseconds) => milliseconds == null
    ? missing
    : milliseconds < 1
    ? '<1 ms'
    : '${milliseconds.round()} ms';

String formatSize(double? gb) {
  if (gb == null) return missing;
  return gb >= 1000 ? '${_terabytes(gb)} TB' : '${_short(gb)} GB';
}

/// "18.6 of 32 GB".
String formatPart(double? usedGb, double? totalGb) {
  if (usedGb == null || totalGb == null) return missing;
  final total = formatSize(totalGb);
  final sameUnit = (usedGb >= 1000) == (totalGb >= 1000);
  final used = usedGb >= 1000 ? _terabytes(usedGb) : _short(usedGb);
  return sameUnit ? '$used of $total' : '${formatSize(usedGb)} of $total';
}

String _terabytes(double gb) => _trim((gb / 1024).toStringAsFixed(2));

String _short(double value) =>
    value >= 100 ? '${value.round()}' : _trim(value.toStringAsFixed(1));

String _trim(String number) =>
    number.contains('.') ? number.replaceFirst(RegExp(r'\.?0+$'), '') : number;
