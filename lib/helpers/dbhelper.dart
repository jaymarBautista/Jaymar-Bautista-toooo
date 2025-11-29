import 'package:contactorgappdb/models/products_list.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  //DB CONSTANTS
  static const String dbName = "product.db";
  static const int dbVersion = 4;

  //Product Tb constants
  static const String prodTb = "products";
  static const String prodColId = "id";
  static const String prodColSku = "SKU";
  static const String prodColName = "name";
  static const String prodColDesc = "description";
  static const String prodColPrice = "price";
  static const String prodColDisc = "discounted_price";
  static const String prodColQuantity = "quantity";
  static const String prodColManufacturer = "manufacturer";
  //TODO:
  /*

  OPEN DB -> CREATE TABLE
  INSERT REC
  UPDATE REC
  DELETE REC 
  FETCH REC   
   */

  static Future<Database> openDb() async {
    var path = join(await getDatabasesPath(), dbName); //location +dbname
    var createSql =
        '''CREATE TABLE IF NOT EXISTS $prodTb (
    $prodColId INTEGER PRIMARY KEY AUTOINCREMENT, 
    $prodColSku TEXT NOT NULL,
    $prodColName VARCHAR(200) NOT NULL,
    $prodColDesc TEXT NOT NULL,
    $prodColPrice DECIMAL(10,4) NOT NULL,
    $prodColDisc DECIMAL(10,4) NOT NULL,
    $prodColQuantity INT NOT NULL,
    $prodColManufacturer TEXT NOT NULL
    );''';
    var db = await openDatabase(
      path,
      version: dbVersion,
      onCreate: (db, version) {
        db.execute(createSql);
        print("table $prodTb created");
      },
      onUpgrade: (db, oldVersion, newVersion) {
        if (newVersion >= oldVersion) {
          db.execute('DROP TABLE IF EXISTS $prodTb');
          db.execute(createSql);
          print("dropped and recreated $prodTb");
        }
      },
    );
    print('db opened');
    return db;
  }

  static void insertRawProduct(Products product) async {
    var db = await openDb();
    var insertSql =
        "INSERT INTO $prodTb VALUES(NULL, '${product.SKU}', '${product.name}', '${product.description}', '${product.price}', '${product.discounted_price}', '${product.quantity}', '${product.manufacturer}')";
    var id = await db.rawInsert(insertSql);
    print("$insertSql Insert record with id: $id");
    await db.close();
  }

  static insertProduct(Products product) async {
    var db = await openDb();
    // Map<String, dynamic> values = {
    // };
    var id = await db.insert(prodTb, product.toMapWithoutId());
    print('inserted record with id $id');
    await db.close();
  }

  static Future<List<Map<String, dynamic>>> fetchProducts() async {
    var db = await openDb();
    return await db.rawQuery("SELECT * FROM $prodTb");
    // print(result);
  }

  static updateProduct(Products product) async {
    var db = await openDb();
    // Map<String, dynamic> values = {
    // };
    var id = await db.update(
      prodTb,
      product.toMapWithoutId(),
      where: "$prodColId = ?",
      whereArgs: [product.id],
    );
    print('updated record with id $id');
    await db.close();
  }

  static deleteItem(Products product) async {
    var db = await openDb();
    var id = await db.delete(
      prodTb,
      where: "$prodColId = ?",
      whereArgs: [product.id],
    );
    print("Deleted record with id $id");
    await db.close();
  }
}
