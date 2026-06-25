import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';

/// 原生平台（Linux/macOS/Windows）的数据库连接。
QueryExecutor openDatabase() {
  return driftDatabase(
    name: 'aim_desktop_cache',
    native: const DriftNativeOptions(shareAcrossIsolates: true),
  );
}

/// 测试用的内存数据库连接。
DatabaseConnection openTestDatabase() {
  return DatabaseConnection(NativeDatabase.memory());
}
