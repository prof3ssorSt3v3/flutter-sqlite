import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import 'dart:io';

/// Opens the database. Call it once and keep the result.
Future<Database> openAppDatabase() async {
  // Android: /data/data/<package>/databases, iOS and macOS: Documents.
  Directory dir = await getApplicationSupportDirectory();
  String path = '${dir.path}/app.db';
  return openDatabase(
    path,
    // Increment the version (and handle it in onUpgrade) on schema changes.
    version: 1,
    onCreate: (db, version) async {
      await db.execute(
        'CREATE TABLE Cheese (id INTEGER PRIMARY KEY, name TEXT NOT NULL, onsale INTEGER NOT NULL)',
      );
    },
  );
}

Future<List<Map>> addCheeses(db) async {
  // var db = await openAppDatabase();

  // Create
  var id1 = await db.insert('Cheese', {'name': 'Cheddar', 'onsale': 0});
  var id2 = await db.insert('Cheese', {'name': 'Gouda', 'onsale': 0});
  var id3 = await db.insert('Cheese', {'name': 'Mozzarella', 'onsale': 1});
  var id4 = await db.insert('Cheese', {'name': 'Swiss', 'onsale': 0});
  // Read
  var rows = await db.query('Cheese', where: 'id > ?', whereArgs: [0]);
  print(rows); // [{id: 3, name: Mozzarella}, {id: 3, name: Swiss}]
  return rows;
  // Optional: many apps keep the database open until they exit.
  //await db.close();
}

Future<List<Map>> getCheeses(db) async {
  // Update
  await db.update('Cheese', {'onsale': 1}, where: 'id = ?', whereArgs: [2]);
  var rows = await db.query('Cheese', where: 'onsale = 1');
  print(rows); // [{id: 2, name: Gouda}, {id: 3, name: Mozzarella}]
  return rows;
  // Optional: many apps keep the database open until they exit.
  //await db.close();
}
