import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../providers/product_provider.dart';

class EditProductScreen extends StatefulWidget {

  final Product product;
  final int index;

  const EditProductScreen({
    super.key,
    required this.product,
    required this.index,
  });

  @override
  State<EditProductScreen> createState() =>
      _EditProductScreenState();
}

class _EditProductScreenState
    extends State<EditProductScreen> {

  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController stockController;

  @override
  void initState() {

    super.initState();

    nameController =
        TextEditingController(text: widget.product.name);

    priceController =
        TextEditingController(
          text: widget.product.price.toString(),
        );

    stockController =
        TextEditingController(
          text: widget.product.stock.toString(),
        );
  }

  @override
  Widget build(BuildContext context) {

    final provider =
    Provider.of<ProductProvider>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text('Editar Producto'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            if (widget.product.imagePath.isNotEmpty)

              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: Image.file(
                  File(widget.product.imagePath),
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

            const SizedBox(height: 20),

            TextField(
              controller: nameController,

              decoration: const InputDecoration(
                labelText: 'Nombre',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: priceController,

              keyboardType:
              TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'Precio',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: stockController,

              keyboardType:
              TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'Stock',
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(

              onPressed: () {

                final updatedProduct = Product(

                  name: nameController.text,

                  price: double.parse(
                    priceController.text,
                  ),

                  stock: int.parse(
                    stockController.text,
                  ),

                  imagePath:
                  widget.product.imagePath,

                  category:
                  widget.product.category,
                );

                provider.updateProduct(
                  widget.index,
                  updatedProduct,
                );

                Navigator.pop(context);
              },

              child: const Text(
                'Guardar Cambios',
              ),
            ),
          ],
        ),
      ),
    );
  }
}