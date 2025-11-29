import 'package:contactorgappdb/helpers/dbhelper.dart';
import 'package:contactorgappdb/models/products_list.dart';
import 'package:contactorgappdb/screens/product_manage/edit_product_screen.dart';
import 'package:contactorgappdb/screens/product_manage/product_add.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';

class ProductManageScreen extends StatefulWidget {
  const ProductManageScreen({super.key});

  @override
  State<ProductManageScreen> createState() => _ProductManageScreenState();
}

class _ProductManageScreenState extends State<ProductManageScreen> {
  void insert(Products product) async {
    // DbHelper.insertRawProduct(products);
    await DbHelper.insertProduct(product);
    setState(() {});
  }

  void fetch() {
    DbHelper.fetchProducts();
  }

  void update(Products product) async {
    await DbHelper.updateProduct(product);
    setState(() {});
  }

  void delete(Products product) async {
    await DbHelper.deleteItem(product);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    DbHelper.openDb();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Product Management"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) {
                    return ProductAddScreen(additem: insert);
                  },
                ),
              );
            },
            icon: Icon(Icons.add_circle),
          ),
        ],
      ),
      body: FutureBuilder(
        future: DbHelper.fetchProducts(),
        builder: (_, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          var products = snapshot.data;
          return ListView.builder(
            itemBuilder: (_, index) {
              var product = products![index];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    key: ValueKey(product['id']),
                    leading: CircleAvatar(
                      child: FadeInImage(
                        placeholder: AssetImage('assets/images/product.png'),
                        image: NetworkImage(
                          'https://icon-library.com/images/product-icon-png/product-icon-png-28.jpg',
                        ),
                      ),
                    ),
                    subtitle: Text("Php ${product['price']}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () async {
                            await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) {
                                  return ProductUpdateScreen(
                                    product: Products(
                                      id: product['id'],
                                      SKU: product['SKU'].toString(),
                                      name: product['name'].toString(),
                                      description: product['description']
                                          .toString(),
                                      price: product['price'].toString(),
                                      discounted_price:
                                          product['discounted_price']
                                              .toString(),
                                      quantity: product['quantity'].toString(),
                                      manufacturer: product['manufacturer']
                                          .toString(),
                                    ),
                                    updateProd: update,
                                  );
                                },
                              ),
                            );
                            setState(() {});
                          },
                          icon: Icon(Icons.edit),
                          color: Colors.yellow,
                        ),
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) {
                                return AlertDialog(
                                  title: Text("Delete Product"),
                                  actions: [
                                    Center(
                                      child: Text(
                                        "This action is irreversible, do you with to continue?",
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            delete(
                                              Products(
                                                id: product['id'],
                                                SKU: product['SKU'].toString(),
                                                name: product['name']
                                                    .toString(),
                                                description:
                                                    product['description']
                                                        .toString(),
                                                price: product['price']
                                                    .toString(),
                                                discounted_price:
                                                    product['discounted_price']
                                                        .toString(),
                                                quantity: product['quantity']
                                                    .toString(),
                                                manufacturer:
                                                    product['manufacturer']
                                                        .toString(),
                                              ),
                                            );
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(
                                            "Delete Item",
                                            style: TextStyle(color: Colors.red),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: Icon(Icons.delete),
                          color: Colors.red,
                        ),
                      ],
                    ),
                    title: Text(product['name']),
                  ),
                ),
              );
            },
            itemCount: products == null ? 0 : products.length,
          );
        },
      ),
    );
  }
}
