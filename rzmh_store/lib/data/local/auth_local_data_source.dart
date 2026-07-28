import 'package:sqflite/sqflite.dart';

import '../../core/database/database_service.dart';
import '../../models/auth/user_model.dart';

class AuthLocalDataSource {
  final DatabaseService _databaseService;

  AuthLocalDataSource(this._databaseService);

  Future<void> saveUser(UserModel user) async {
    final db = await _databaseService.database;

    await db.insert(
      'user',
      user.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<UserModel?> getUser() async {
    final db = await _databaseService.database;

    final result = await db.query('user', limit: 1);

    if (result.isEmpty) return null;

    return UserModel.fromJson(result.first);
  }

  Future<void> updateUser(UserModel user) async {
    final db = await _databaseService.database;

    await db.update(
      'user',
      user.toJson(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<void> clearUser() async {
    final db = await _databaseService.database;

    await db.delete('user');
  }

  Future<bool> isLoggedIn() async {
    return (await getUser()) != null;
  }
}
