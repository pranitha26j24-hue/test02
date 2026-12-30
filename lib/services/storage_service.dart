import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// Persists NotiLingo state locally as JSON with safe fallback on web/tests.
///
/// Uses pure `dart:io` without native plugin symlinks so the project builds
/// smoothly across Android, Web, and Windows out of the box.
class StorageService {
  StorageService({this.enableDiskStorage = true});

  final bool enableDiskStorage;
  static const String _fileName = 'notilingo_state_v1.json';
  Map<String, dynamic>? _memoryFallback;

  File _resolveFile() {
    final sep = Platform.pathSeparator;
    final baseDir = Platform.environment['LOCALAPPDATA'] ??
        Platform.environment['HOME'] ??
        Directory.systemTemp.path;
    final dir = Directory('$baseDir${sep}NotiLingo');
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    return File('${dir.path}$sep$_fileName');
  }

  Future<Map<String, dynamic>?> readState() async {
    if (!enableDiskStorage || kIsWeb) {
      return _memoryFallback;
    }
    try {
      final file = _resolveFile();
      if (!await file.exists()) return null;
      final raw = await file.readAsString();
      if (raw.trim().isEmpty) return null;
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return _memoryFallback;
    }
  }

  Future<void> writeState(Map<String, dynamic> json) async {
    _memoryFallback = json;
    if (!enableDiskStorage || kIsWeb) return;
    try {
      final file = _resolveFile();
      await file.writeAsString(jsonEncode(json));
    } catch (_) {
      // Silently keep in-memory state if disk access is unavailable.
    }
  }

  Future<void> clearState() async {
    _memoryFallback = null;
    if (!enableDiskStorage || kIsWeb) return;
    try {
      final file = _resolveFile();
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // Ignore cleanup errors.
    }
  }
}
