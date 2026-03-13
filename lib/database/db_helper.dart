import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/fire_report.dart';

class DBHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'fire_alert.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE fire_reports(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          reporter TEXT,
          location TEXT,
          severity TEXT,
          description TEXT,
          date TEXT
        )
        ''');
      },
    );
  }

  Future<int> insertReport(FireReport report) async {
    final db = await database;
    return await db.insert('fire_reports', report.toMap());
  }

  Future<List<FireReport>> getReports() async {
    final db = await database;
    final result = await db.query('fire_reports');

    return result.map((e) => FireReport.fromMap(e)).toList();
  }
}