import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/contact.dart';

class DatabaseHelper {
  // Singleton instance
  static final DatabaseHelper instance =
  DatabaseHelper._internal();

  static Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() {
    return instance;
  }

  // =========================================================
  // DATABASE GETTER
  // =========================================================

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();

    return _database!;
  }

  // =========================================================
  // INITIALIZE DATABASE
  // =========================================================

  Future<Database> _initDatabase() async {
    final databasePath =
    await getDatabasesPath();

    final path = join(
      databasePath,
      'contact_management.db',
    );

    return await openDatabase(
      path,

      version: 1,

      onCreate: _createDatabase,
    );
  }

  // =========================================================
  // CREATE TABLE
  // =========================================================

  Future<void> _createDatabase(
      Database db,
      int version,
      ) async {
    await db.execute('''
      CREATE TABLE contacts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        phone TEXT NOT NULL,
        email TEXT NOT NULL,
        address TEXT NOT NULL,
        isFavorite INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  // =========================================================
  // CREATE / INSERT
  // =========================================================

  Future<int> insertContact(
      Contact contact,
      ) async {
    final db = await database;

    return await db.insert(
      'contacts',
      contact.toMap(),
    );
  }

  // =========================================================
  // READ ALL CONTACTS
  // =========================================================

  Future<List<Contact>> getContacts() async {
    final db = await database;

    final result = await db.query(
      'contacts',
      orderBy: 'name ASC',
    );

    return result
        .map(
          (map) => Contact.fromMap(map),
    )
        .toList();
  }

  // =========================================================
  // SEARCH
  // =========================================================

  Future<List<Contact>> searchContacts(
      String query,
      ) async {
    final db = await database;

    final result = await db.query(
      'contacts',

      where: 'name LIKE ?',

      whereArgs: [
        '%$query%',
      ],

      orderBy: 'name ASC',
    );

    return result
        .map(
          (map) => Contact.fromMap(map),
    )
        .toList();
  }

  // =========================================================
  // GET FAVORITES
  // =========================================================

  Future<List<Contact>>
  getFavoriteContacts() async {
    final db = await database;

    final result = await db.query(
      'contacts',

      where: 'isFavorite = ?',

      whereArgs: [1],

      orderBy: 'name ASC',
    );

    return result
        .map(
          (map) => Contact.fromMap(map),
    )
        .toList();
  }

  // =========================================================
  // UPDATE
  // =========================================================

  Future<int> updateContact(
      Contact contact,
      ) async {
    final db = await database;

    return await db.update(
      'contacts',

      contact.toMap(),

      where: 'id = ?',

      whereArgs: [
        contact.id,
      ],
    );
  }

  // =========================================================
  // DELETE
  // =========================================================

  Future<int> deleteContact(
      int id,
      ) async {
    final db = await database;

    return await db.delete(
      'contacts',

      where: 'id = ?',

      whereArgs: [id],
    );
  }

  // =========================================================
  // FAVORITE TOGGLE
  // =========================================================

  Future<int> toggleFavorite(
      Contact contact,
      ) async {
    final db = await database;

    final newValue =
    contact.isFavorite == 1
        ? 0
        : 1;

    return await db.update(
      'contacts',

      {
        'isFavorite': newValue,
      },

      where: 'id = ?',

      whereArgs: [
        contact.id,
      ],
    );
  }
}