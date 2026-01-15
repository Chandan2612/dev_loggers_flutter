import 'package:dev_loggers_flutter/src/dev_logger_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DevLog Utility Tests', () {
    test('success() runs without crashing', () {
      expect(() => DevLog.success("Test Success Message"), returnsNormally);
    });

    test('error() runs without crashing', () {
      expect(() => DevLog.error("Test Error Message"), returnsNormally);
    });

    test('warn() runs without crashing', () {
      expect(() => DevLog.warn("Test Warning Message"), returnsNormally);
    });

    test('info() runs without crashing', () {
      expect(() => DevLog.info("Test Info Message"), returnsNormally);
    });

    test('custom log() runs without crashing', () {
      expect(
        () => DevLog.log("Custom Message", tag: "TEST", color: DevLog.blue),
        returnsNormally,
      );
    });
  });
}
