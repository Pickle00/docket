const List<String> _days = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];
const List<String> _months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

/// "Thursday 31 December".
String formatDay(DateTime date) =>
    '${_days[date.weekday - 1]} ${date.day} ${_months[date.month - 1]}';

String twoDigits(int number) => '$number'.padLeft(2, '0');

/// Minutes since midnight as "21:30".
String formatTimeOfDay(int minutes) =>
    '${twoDigits(minutes ~/ 60)}:${twoDigits(minutes % 60)}';
