import 'package:contactorgappdb/helpers/dbhelper.dart';

class Products {
  late String SKU;
  late String name;
  late String description;
  late String price;
  late String discounted_price;
  late String quantity;
  late String manufacturer;
  late int id;
  Products({
    required this.id,
    required this.SKU,
    required this.name,
    required this.description,
    required this.price,
    required this.discounted_price,
    required this.quantity,
    required this.manufacturer,
  });
  Products.withoutId({
    this.id = 0,
    required this.SKU,
    required this.name,
    required this.description,
    required this.price,
    required this.discounted_price,
    required this.quantity,
    required this.manufacturer,
  });

  Map<String, dynamic> toMap() {
    return {
      DbHelper.prodColId: id,
      DbHelper.prodColSku: SKU,
      DbHelper.prodColName: name,
      DbHelper.prodColDesc: description,
      DbHelper.prodColPrice: price,
      DbHelper.prodColDisc: discounted_price,
      DbHelper.prodColQuantity: quantity,
      DbHelper.prodColManufacturer: manufacturer,
    };
  }

  Map<String, dynamic> toMapWithoutId() {
    return {
      DbHelper.prodColSku: SKU,
      DbHelper.prodColName: name,
      DbHelper.prodColDesc: description,
      DbHelper.prodColPrice: price,
      DbHelper.prodColDisc: discounted_price,
      DbHelper.prodColQuantity: quantity,
      DbHelper.prodColManufacturer: manufacturer,
    };
  }
}
