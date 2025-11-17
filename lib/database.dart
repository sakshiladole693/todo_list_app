import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class ToDoDatabase {
  ///CREATE DATABASE
  Future<Database> createDB() async {
    Database db = await openDatabase(
      join(await getDatabasesPath(), "TodoDB.db"),
      version: 1,
      onCreate: (db, version) {
        db.execute('''
          CREATE TABLE Todo (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            date TEXT,
            toDoImage TEXT
          )
        ''');
      },
    );
    return db;
  }

  ///GET DATA
  Future<List<Map>> getTodoItems() async {
    Database localDb = await createDB();
    List<Map> todoDbList = await localDb.query("Todo");
    return todoDbList;
  }

  ///ADD DATA
  void insertTodoItem(Map<String, dynamic> toDoObj) async {
    Database localDb = await createDB();
    await localDb.insert(
      "Todo",
      toDoObj,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  ///UPDATE DATA
  void updateTodoItem(Map<String, dynamic> toDoObj) async {
    Database localDb = await createDB();
    await localDb.update(
      "Todo",
      toDoObj,
      where: "id=?",
      whereArgs: [toDoObj['id']],
    );
  }

  ///DELETE DATA
  void deleteTodoItem(int toDoId) async {
    Database localDb = await createDB();
    await localDb.delete("Todo", where: "id=?", whereArgs: [toDoId]);
  }
}
