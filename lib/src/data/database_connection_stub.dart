import 'package:drift/drift.dart';

/// 默认存根 —— 在不支持的平台上抛出错误。
QueryExecutor openDatabase() =>
    throw UnsupportedError('当前平台不支持 drift 数据库');

/// 测试用的内存数据库连接（仅原生平台可用）。
DatabaseConnection openTestDatabase() =>
    throw UnsupportedError('当前平台不支持内存数据库');
