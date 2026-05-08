import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/product_card.dart';
import 'add_product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String search = '';

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<ProductProvider>(context);

    final products = provider.products.where((product) {

      return product.name
          .toLowerCase()
          .contains(search.toLowerCase());

    }).toList();

    final totalProducts = provider.products.length;

    final lowStock = provider.products
        .where((product) => product.stock <= 5)
        .length;

    final totalValue = provider.products.fold(
      0.0,
          (sum, item) => sum + (item.price * item.stock),
    );

    return Scaffold(

      floatingActionButton: FloatingActionButton(
        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddProductScreen(),
            ),
          );
        },

        child: const Icon(Icons.add),
      ),

      body: SafeArea(

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'SmartStock',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                'Control inteligente de inventario',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 25),

              TextField(

                onChanged: (value) {
                  setState(() {
                    search = value;
                  });
                },

                decoration: InputDecoration(
                  hintText: 'Buscar productos...',
                  prefixIcon: const Icon(Icons.search),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(

                height: 180,

                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  physics: const NeverScrollableScrollPhysics(),

                  children: [

                    DashboardCard(
                      title: 'Productos',
                      value: '$totalProducts',
                      icon: Icons.inventory_2,
                    ),

                    DashboardCard(
                      title: 'Stock Bajo',
                      value: '$lowStock',
                      icon: Icons.warning_amber_rounded,
                    ),

                    DashboardCard(
                      title: 'Valor Total',
                      value: '\$${totalValue.toStringAsFixed(0)}',
                      icon: Icons.attach_money,
                    ),

                    const DashboardCard(
                      title: 'Categorías',
                      value: '4',
                      icon: Icons.category,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Productos',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Expanded(

                child: products.isEmpty

                    ? const Center(
                  child: Text(
                    'No hay productos',
                  ),
                )

                    : ListView.builder(

                  itemCount: products.length,

                  itemBuilder: (context, index) {

                    final product = products[index];

                    return ProductCard(
                      product: product,
                      index: index,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}