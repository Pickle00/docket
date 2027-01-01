import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:flutter/painting.dart';

/// What the apps are ranked by.
enum AppSort {
  cpu('CPU'),
  memory('Memory');

  const AppSort(this.label);

  final String label;
}

/// The one app shown large and the four under it.
const int shownApps = 5;

double appAmount(AppUsageModel app, AppSort sort) => switch (sort) {
  AppSort.cpu => app.cpu,
  AppSort.memory => app.memoryGb,
};

/// The busiest first.
List<AppUsageModel> topApps(List<AppUsageModel> apps, AppSort sort) =>
    ([...apps]
          ..sort((a, b) => appAmount(b, sort).compareTo(appAmount(a, sort))))
        .take(shownApps)
        .toList();

/// Its share of the processor, or of all the PC's memory.
double? appPercent(AppUsageModel app, AppSort sort, double? totalGb) =>
    switch (sort) {
      AppSort.cpu => app.cpu,
      AppSort.memory =>
        totalGb == null || totalGb <= 0 ? null : app.memoryGb / totalGb * 100,
    };

/// The color of the app's icon. [fallback] stands in without an icon, and at
/// night, when there is only one color.
Color appTint(AppIconModel? icon, DeskColors colors, Color fallback) =>
    icon == null || colors.night ? fallback : Color(0xFF000000 | icon.color);

/// "780 MB" or "2.4 GB".
String formatAppMemory(double gb) =>
    gb < 1 ? '${(gb * 1024).round()} MB' : formatSize(gb);
