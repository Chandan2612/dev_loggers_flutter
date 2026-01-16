import 'dart:io';

/// A utility class for colorful, timestamped logging.
/// This version prints in both Debug and Release modes.
class DevLog {
  static const String green = '\x1B[32m';
  static const String red = '\x1B[31m';
  static const String blue = '\x1B[34m';
  static const String yellow = '\x1B[33m';
  static const String cyan = '\x1B[36m';
  static const String _reset = '\x1B[0m';

  /// The main logging method that prints to the console in all modes.
  static void log(dynamic message, {String tag = 'LOG', String color = green}) {
    DateTime now = DateTime.now();
    String timeStamp = "${now.hour.toString().padLeft(2, '0')}:"
                       "${now.minute.toString().padLeft(2, '0')}:"
                       "${now.second.toString().padLeft(2, '0')}."
                       "${now.millisecond.toString().padLeft(3, '0')}";

    // 1. Using stdout for terminal colors (DSA/CLI)
    stdout.writeln('$color[$timeStamp] [$tag]: $message$_reset');

    // 2. Using print for IDE Debug Consoles and Production logs (Flutter)
    // Note: ANSI colors might show as raw text in some production log viewers.
    print('$color[$timeStamp] [$tag]: $message$_reset');
  }

  static void success(dynamic message) => log(message, tag: 'SUCCESS', color: green);
  static void error(dynamic message) => log(message, tag: 'ERROR', color: red);
  static void warn(dynamic message) => log(message, tag: 'WARN', color: yellow);
  static void info(dynamic message) => log(message, tag: 'INFO', color: cyan);
}
