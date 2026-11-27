import 'dart:convert';
import 'dart:io';

/// Utility functions for persisting JSON data in the project root.
class JsonPersistence {
  /// Reads a JSON file and returns the decoded object.
  /// Returns null if the file does not exist or cannot be parsed.
  static dynamic readJson(String relativePath) {
    final file = File(relativePath);
    if (!file.existsSync()) return null;
    try {
      final contents = file.readAsStringSync();
      return jsonDecode(contents);
    } catch (_) {
      return null;
    }
  }

  /// Writes [data] as pretty‑printed JSON to [relativePath].
  static void writeJson(String relativePath, Object data) {
    final file = File(relativePath);
    final encoder = const JsonEncoder.withIndent('  ');
    file.writeAsStringSync(encoder.convert(data));
  }
}
