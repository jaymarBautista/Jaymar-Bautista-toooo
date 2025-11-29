import 'package:contactorgappdb/screens/product_manage/product_manage_screen.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ContactOrganizerDB());
}

class ContactOrganizerDB extends StatelessWidget {
  const ContactOrganizerDB({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProductManageScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
