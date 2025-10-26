import 'package:intl/intl.dart';

const dateFormatServer = "yyyy-MM-dd";

extension StringUtils on String {
  String toServerDateFormat() {
    try {
      final format = DateFormat(dateFormatServer);
      final DateFormat formatter = DateFormat(dateFormatServer);
      return formatter.format(format.parse(this));
    } catch (e) {}
    return this;
  }

  String toDateFormat() {
    try {
      final format = DateFormat(dateFormatServer);
      final DateFormat formatter = DateFormat('MMM d, y');
      return formatter.format(format.parse(this));
    } catch (e) {}
    return this;
  }
}