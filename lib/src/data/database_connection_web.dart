import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

/// Web（含 WASM）平台的数据库连接。
QueryExecutor openDatabase() {
  return driftDatabase(
    name: 'aim_desktop_cache',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.dart.js'),
    ),
  );
}

/// Web 平台不支持 NativeDatabase.memory()。
DatabaseConnection openTestDatabase() =>
    throw UnsupportedError('测试数据库在 Web 平台不可用');
