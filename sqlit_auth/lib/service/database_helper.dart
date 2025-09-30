import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database?database;

  static Future<Database?> getDataBase() async {
    if(database==null){
      final dbLocation=await getDatabasesPath();
      final dbPathName=join(dbLocation,"UserList.db");
      database =await openDatabase(dbPathName,version: 1,onCreate: (db,version) async {
       await db.execute ("CREATE TABLE Users(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, email TEXT,password TEXT)");
      });
    }
    return database;
  }

  static Future<int?> insertUser(Map<String,dynamic>data) async {
   final db= await getDataBase();
   final id= await db?.insert("Users", data);
    return id;
  }

  static Future<List<Map<String,Object?>>> getUser(String email,String password) async {
    final db=await getDataBase();
    final result=await db!.query("Users",where: "email=? And password=?",whereArgs:[email,password]);
    return result;
  }


}