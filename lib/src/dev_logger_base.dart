import 'dart:io';
import 'package:flutter/foundation.dart';

/// A utility class for colorful, timestamped logging in Flutter apps.
///
/// This class handles ANSI color codes for debug consoles and automatically
/// strips them for release builds to ensure safe logging in production.
class DevLog {
  /// ANSI Escape code for Green text (Success).
  static const String green = '\x1B[32m';

  /// ANSI Escape code for Red text (Errors).
  static const String red = '\x1B[31m';

  /// ANSI Escape code for Blue text.
  static const String blue = '\x1B[34m';

  /// ANSI Escape code for Yellow text (Warnings).
  static const String yellow = '\x1B[33m';

  /// ANSI Escape code for Cyan text (Info).
  static const String cyan = '\x1B[36m';

  /// Internal reset code to stop coloring after the message.
  static const String _reset = '\x1B[0m';

  /// The main logging method that prints formatted messages to the console.
  ///
  /// * [message]: The object or string you want to log.
  /// * [tag]: A short label to categorize the log (default: 'LOG').
  /// * [color]: The ANSI color code to use (default: [green]).
  ///
  /// Example:
  /// ```dart
  /// DevLog.log("Hello", tag: "TEST", color: DevLog.blue);
  /// ```
  static void log(dynamic message, {String tag = 'LOG', String color = green}) {
    DateTime now = DateTime.now();
    String timeStamp = "${now.hour.toString().padLeft(2, '0')}:"
                       "${now.minute.toString().padLeft(2, '0')}:"
                       "${now.second.toString().padLeft(2, '0')}."
                       "${now.millisecond.toString().padLeft(3, '0')}";

    if (kDebugMode) {
      // stdout.writeln works best for PowerShell color support
      stdout.writeln('$color[$timeStamp] [$tag]: $message$_reset');
    } else {
      // Standard print for release mode (Logcat/Console)
      print('[$timeStamp] [$tag]: $message');
    }
  }

  /// Logs a [message] in green with the tag "SUCCESS".
  ///
  /// Use this for successful operations, like API responses or login completion.
  static void success(dynamic message) => log(message, tag: 'SUCCESS', color: green);

  /// Logs a [message] in red with the tag "ERROR".
  ///
  /// Use this inside catch blocks or for validation failures.
  static void error(dynamic message) => log(message, tag: 'ERROR', color: red);

  /// Logs a [message] in yellow with the tag "WARN".
  ///
  /// Use this for non-critical issues or potential problems.
  static void warn(dynamic message) => log(message, tag: 'WARN', color: yellow);

  /// Logs a [message] in cyan with the tag "INFO".
  ///
  /// Use this for general app flow tracking.
  static void info(dynamic message) => log(message, tag: 'INFO', color: cyan);
}
