import 'package:contactorgappdb/models/products_list.dart';
import 'package:contactorgappdb/screens/product_manage/product_manage_screen.dart';
import 'package:flutter/material.dart';

class ProductAddScreen extends StatefulWidget {
  ProductAddScreen({super.key, required this.additem});
  Function additem;

  @override
  State<ProductAddScreen> createState() => _ProductAddScreenState();
}

class _ProductAddScreenState extends State<ProductAddScreen> {
  var skuCtrl = TextEditingController();
  var nameCtrl = TextEditingController();
  var descriptionsCtrl = TextEditingController();
  var priceCtrl = TextEditingController();
  var discountedCtrl = TextEditingController();
  var quantityCtrl = TextEditingController();
  var manufacturerCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(" Add Product"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: skuCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("SKU"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Name"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: descriptionsCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Description"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: priceCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Price"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: discountedCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Discounted Price"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: quantityCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Quantity"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: manufacturerCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Manufacturer"),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) {
                          return AlertDialog(
                            title: Text("Add item"),
                            actions: [
                              Center(
                                child: Text(
                                  '''Are you sure to add ${nameCtrl.text}?
                                    
                                  ''',
                                  style: TextStyle(fontSize: 18),
                                ),
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text(
                                      "Cancel",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      widget.additem(
                                        Products.withoutId(
                                          SKU: skuCtrl.text,
                                          name: nameCtrl.text,
                                          description: descriptionsCtrl.text,
                                          price: priceCtrl.text,
                                          discounted_price: discountedCtrl.text,
                                          quantity: quantityCtrl.text,
                                          manufacturer: manufacturerCtrl.text,
                                        ),
                                      );

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) {
                                            return ProductManageScreen();
                                          },
                                        ),
                                      );
                                      setState(() {});
                                    },

                                    child: Text(
                                      "Add",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text("Add Product"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purpleAccent,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
