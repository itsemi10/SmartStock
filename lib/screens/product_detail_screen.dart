import 'dart:io';

import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../utils/app_colors.dart';

class ProductDetailScreen extends StatelessWidget {

  final Product product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Detalles del producto'),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(24),

              child: product.imagePath.isEmpty
                  ? Container(
                height: 250,
                width: double.infinity,
                color: Colors.grey.shade300,

                child: const Icon(
                  Icons.inventory,
                  size: 80,
                ),
              )
                  : Image.file(
                File(product.imagePath),
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              product.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Container(

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  Row(
                    children: [

                      const Icon(
                        Icons.inventory_2,
                        color: AppColors.primary,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        'Stock disponible: ${product.stock}',
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [

                      const Icon(
                        Icons.attach_money,
                        color: AppColors.primary,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        '\$${product.price}',
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
