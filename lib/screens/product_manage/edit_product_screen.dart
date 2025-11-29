import 'package:contactorgappdb/models/products_list.dart';
import 'package:flutter/material.dart';

class ProductUpdateScreen extends StatefulWidget {
  final Products product;

  ProductUpdateScreen({
    required this.product,
    super.key,
    required this.updateProd,
  });
  Function updateProd;
  @override
  State<ProductUpdateScreen> createState() => _ProductUpdateScreenState();
}

class _ProductUpdateScreenState extends State<ProductUpdateScreen> {
  late TextEditingController skuCtrl;
  late TextEditingController nameCtrl;
  late TextEditingController descriptionsCtrl;
  late TextEditingController priceCtrl;
  late TextEditingController discountedCtrl;
  late TextEditingController quantityCtrl;
  late TextEditingController manufacturerCtrl;

  @override
  void initState() {
    super.initState();
    skuCtrl = TextEditingController(text: widget.product.SKU);
    nameCtrl = TextEditingController(text: widget.product.name);
    descriptionsCtrl = TextEditingController(text: widget.product.description);
    priceCtrl = TextEditingController(text: widget.product.price);
    discountedCtrl = TextEditingController(
      text: widget.product.discounted_price,
    );
    quantityCtrl = TextEditingController(text: widget.product.quantity);
    manufacturerCtrl = TextEditingController(text: widget.product.manufacturer);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update Product"),
        foregroundColor: Colors.white,
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            buildTextField("SKU", skuCtrl),
            buildTextField("Name", nameCtrl),
            buildTextField("Description", descriptionsCtrl),
            buildTextField("Price", priceCtrl),
            buildTextField("Discount Price", discountedCtrl),
            buildTextField("Quantity", quantityCtrl),
            buildTextField("Manufacturer", manufacturerCtrl),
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
                              title: Text("Update Data"),

                              actions: [
                                Center(
                                  child: Text(
                                    '''Do you wish to update this product?
                                    
                                    ''',
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                        "Cancel",
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        widget.product.SKU = skuCtrl.text;
                                        widget.product.name = nameCtrl.text;
                                        widget.product.description =
                                            descriptionsCtrl.text;
                                        widget.product.price = priceCtrl.text;
                                        widget.product.discounted_price =
                                            discountedCtrl.text;
                                        widget.product.quantity =
                                            quantityCtrl.text;
                                        widget.product.manufacturer =
                                            manufacturerCtrl.text;

                                        widget.updateProd(widget.product);

                                        setState(() {
                                          Navigator.of(context).pop();
                                        });
                                        Navigator.of(context).pop();
                                      },
                                      child: Text(
                                        "Update Product",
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
                      child: Text("Save Changes"),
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
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: label,
        ),
      ),
    );
  }
}
