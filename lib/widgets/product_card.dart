import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../providers/product_provider.dart';
import '../screens/edit_product_screen.dart';

class ProductCard extends StatelessWidget {

  final Product product;
  final int index;

  const ProductCard({
    super.key,
    required this.product,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      margin: const EdgeInsets.only(bottom: 15),

      color: product.stock <= 5
          ? Colors.red.shade100
          : Colors.white,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: ListTile(

        contentPadding: const EdgeInsets.all(12),

        leading: ClipRRect(

          borderRadius: BorderRadius.circular(12),

          child: product.imagePath.isNotEmpty

              ? Image.file(
            File(product.imagePath),
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          )

              : Container(
            width: 60,
            height: 60,
            color: Colors.grey.shade300,

            child: const Icon(
              Icons.image,
            ),
          ),
        ),

        title: Text(
          product.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 5),

            Text(
              'Precio: \$${product.price}',
            ),

            Text(
              'Stock: ${product.stock}',
            ),

            Text(
              'Categoría: ${product.category}',
            ),

            if (product.stock <= 5)

              const Text(
                '⚠️ Stock Bajo',

                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),

        trailing: PopupMenuButton(

          itemBuilder: (context) => [

            const PopupMenuItem(
              value: 'edit',
              child: Text('Editar'),
            ),

            const PopupMenuItem(
              value: 'delete',
              child: Text('Eliminar'),
            ),
          ],

          onSelected: (value) {

            if (value == 'edit') {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) =>
                      EditProductScreen(
                        product: product,
                        index: index,
                      ),
                ),
              );
            }

            if (value == 'delete') {

              Provider.of<ProductProvider>(
                context,
                listen: false,
              ).deleteProduct(index);
            }
          },
        ),
      ),
    );
  }
}