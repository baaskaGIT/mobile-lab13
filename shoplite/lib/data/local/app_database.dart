// Лаборатори 5 — Даалгавар B2. SQLite өгөгдлийн сан нээх.

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

const _dbName = 'shoplite.db';
const _dbVersion = 2; // v1 → v2: orders.note багана нэмсэн (Бонус B1)

/// SQLite өгөгдлийн сан нээх. Анх удаа бол хүснэгтүүдийг үүсгэнэ.
/// Тестэд [factory]-д databaseFactoryFfi, [path]-д inMemoryDatabasePath өгнө.
Future<Database> openAppDatabase({DatabaseFactory? factory, String? path}) async {
  final f = factory ?? databaseFactory;
  final dbPath = path ?? p.join(await f.getDatabasesPath(), _dbName);
  return f.openDatabase(
    dbPath,
    options: OpenDatabaseOptions(
      version: _dbVersion,
      // SQLite-д FOREIGN KEY анхдагчаар унтраалттай — үүнгүйгээр ON DELETE CASCADE ажиллахгүй.
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      // Шинэ суулгалт: хүснэгтүүдийг хамгийн сүүлийн схемээр үүсгэнэ.
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE orders(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            created_at TEXT NOT NULL,
            status TEXT NOT NULL,
            customer_name TEXT NOT NULL,
            phone TEXT NOT NULL,
            address TEXT NOT NULL,
            delivery TEXT NOT NULL,
            total REAL NOT NULL,
            note TEXT
          )''');
        await db.execute('''
          CREATE TABLE order_items(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
            product_id INTEGER NOT NULL,
            title TEXT NOT NULL,
            price REAL NOT NULL,
            quantity INTEGER NOT NULL
          )''');
      },
      // Хуучин хувилбар суусан утас: өгөгдлийг устгахгүйгээр схемийг шинэчилнэ (Бонус B1).
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) await db.execute('ALTER TABLE orders ADD COLUMN note TEXT');
      },
    ),
  );
}
