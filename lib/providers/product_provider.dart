import 'package:flutter/material.dart';

import '../models/product_model.dart';

class ProductProvider extends ChangeNotifier {

  final List<Product> products = [];

  void addProduct(Product product) {

    products.add(product);

    notifyListeners();
  }

  void deleteProduct(int index) {

    products.removeAt(index);

    notifyListeners();
  }

  void updateProduct(
      int index,
      Product updatedProduct,
      ) {

    products[index] = updatedProduct;

    notifyListeners();
  }
}
