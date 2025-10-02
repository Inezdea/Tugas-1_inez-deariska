import 'package:belajarflutter/column_widget.dart' show ColumnWidget;
import 'package:belajarflutter/ui/produk_form.dart';
import 'package:flutter/material.dart';

import 'row_widget.dart' show RowWidget;


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "belajarflutter",
      home: ProdukForm(),
    );
  }
}
