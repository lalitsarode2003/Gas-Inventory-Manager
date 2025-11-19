import 'dart:developer';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/gas_entry_model.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> initDB() async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    String path = join(dbPath, 'gas_agency.db');

    _db = await openDatabase(
      path,
      version: 2, // bumped from 1 -> 2
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE gas_entries(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            units REAL,
            rate REAL,
            date TEXT,
            returned INTEGER DEFAULT 0,
            isUpdated INTEGER DEFAULT 0
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 3) {
          // add returned column for existing DBs
          try {
            await db.execute('ALTER TABLE gas_entries ADD COLUMN returned INTEGER DEFAULT 0;');
          } catch (e) {
            // ignore if column already exists or other minor errors
            log('DB upgrade error: $e');
          }
        }
      },
    );
    return _db!;
  }

  static Future<int> insert(GasEntry entry) async {
    final db = await initDB();
    return await db.insert('gas_entries', entry.toMap());
  }

  static Future<List<GasEntry>> getEntries() async {
    final db = await initDB();
    final result = await db.query('gas_entries', orderBy: 'id DESC');
    return result.map((e) => GasEntry.fromMap(e)).toList();
  }

  static Future<int> delete(int id) async {
    final db = await initDB();
    return await db.delete('gas_entries', where: 'id = ?', whereArgs: [id]);
  }

  static Future<int> update(GasEntry entry) async {
    final db = await initDB();
    return await db.update(
      'gas_entries',
      entry.toMap(),
      where: 'id = ?',
      whereArgs: [entry.id],
    );
  }
}
