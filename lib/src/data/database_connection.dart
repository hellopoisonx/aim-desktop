/// 平台条件导出：根据编译目标自动选择正确的数据库连接实现。
///
/// - `dart.library.ffi` → 原生平台 (Linux/macOS/Windows)
/// - `dart.library.js_interop` → Web/WASM 平台
library;

export 'database_connection_stub.dart'
    if (dart.library.ffi) 'database_connection_native.dart'
    if (dart.library.js_interop) 'database_connection_web.dart';
