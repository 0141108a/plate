import '../../l10n/app_localizations.dart';

String weekdayName(AppLocalizations l, int weekday) => switch (weekday) {
  DateTime.monday => l.weekday1,
  DateTime.tuesday => l.weekday2,
  DateTime.wednesday => l.weekday3,
  DateTime.thursday => l.weekday4,
  DateTime.friday => l.weekday5,
  DateTime.saturday => l.weekday6,
  DateTime.sunday => l.weekday7,
  _ => l.weekday1,
};

String weekdayShort(AppLocalizations l, int weekday) => switch (weekday) {
  DateTime.monday => l.weekdayShort1,
  DateTime.tuesday => l.weekdayShort2,
  DateTime.wednesday => l.weekdayShort3,
  DateTime.thursday => l.weekdayShort4,
  DateTime.friday => l.weekdayShort5,
  DateTime.saturday => l.weekdayShort6,
  DateTime.sunday => l.weekdayShort7,
  _ => l.weekdayShort1,
};
