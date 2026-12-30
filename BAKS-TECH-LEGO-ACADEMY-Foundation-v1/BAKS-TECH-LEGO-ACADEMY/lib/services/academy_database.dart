import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AcademyDatabase {
  AcademyDatabase._();
  static final AcademyDatabase instance = AcademyDatabase._();
  Database? _db;

  Future<void> initialize() async {
    final dbPath = await getDatabasesPath();
    _db = await openDatabase(
      join(dbPath, 'baks_lego_academy.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT NOT NULL UNIQUE,
            display_name TEXT NOT NULL,
            salt TEXT NOT NULL,
            password_hash TEXT NOT NULL,
            role TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE progress (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id INTEGER NOT NULL,
            lesson_id TEXT NOT NULL,
            completed INTEGER NOT NULL DEFAULT 0,
            updated_at TEXT NOT NULL,
            UNIQUE(user_id, lesson_id),
            FOREIGN KEY(user_id) REFERENCES users(id)
          )
        ''');
      },
    );
    await _seedAdmin();
  }

  Database get db {
    final value = _db;
    if (value == null) throw StateError('Database has not been initialized.');
    return value;
  }

  String _hash(String password, String salt) =>
      sha256.convert(utf8.encode('$salt:$password')).toString();

  String _newSalt() {
    final random = Random.secure();
    return List<int>.generate(16, (_) => random.nextInt(256))
        .map((v) => v.toRadixString(16).padLeft(2, '0'))
        .join();
  }

  Future<void> _seedAdmin() async {
    final existing = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: ['admin'],
      limit: 1,
    );
    if (existing.isNotEmpty) return;

    const password = 'ChangeMe123!';
    final salt = _newSalt();
    await db.insert('users', {
      'username': 'admin',
      'display_name': 'BAKS TECH Administrator',
      'salt': salt,
      'password_hash': _hash(password, salt),
      'role': 'admin',
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<Map<String, Object?>?> login(String username, String password) async {
    final rows = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username.trim().toLowerCase()],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    final user = rows.first;
    final expected = user['password_hash'] as String;
    final actual = _hash(password, user['salt'] as String);
    if (expected != actual) return null;
    return user;
  }

  Future<void> register({
    required String username,
    required String displayName,
    required String password,
  }) async {
    final cleanUsername = username.trim().toLowerCase();
    if (cleanUsername.length < 3) {
      throw Exception('Username must contain at least 3 characters.');
    }
    if (password.length < 8) {
      throw Exception('Password must contain at least 8 characters.');
    }
    final salt = _newSalt();
    await db.insert('users', {
      'username': cleanUsername,
      'display_name': displayName.trim(),
      'salt': salt,
      'password_hash': _hash(password, salt),
      'role': 'student',
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, Object?>>> getStudents() async {
    return db.query('users', where: 'role = ?', whereArgs: ['student'],
        orderBy: 'created_at DESC');
  }

  Future<int> countStudents() async {
    final result = await db.rawQuery(
      "SELECT COUNT(*) AS total FROM users WHERE role = 'student'",
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<void> markLessonComplete(int userId, String lessonId) async {
    await db.insert(
      'progress',
      {
        'user_id': userId,
        'lesson_id': lessonId,
        'completed': 1,
        'updated_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<bool> isLessonComplete(int userId, String lessonId) async {
    final rows = await db.query(
      'progress',
      where: 'user_id = ? AND lesson_id = ? AND completed = 1',
      whereArgs: [userId, lessonId],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  Future<int> completedLessons(int userId) async {
    final result = await db.rawQuery(
      'SELECT COUNT(*) AS total FROM progress WHERE user_id = ? AND completed = 1',
      [userId],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }
}
