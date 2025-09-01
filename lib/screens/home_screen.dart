import 'package:flutter/material.dart';
import '../models/product.dart';
import 'add_new_product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> productList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product List')),
      body: productList.isEmpty
          ? const Center(child: Text('No products yet'))
          : ListView.builder(
        itemCount: productList.length,
        itemBuilder: (context, index) {
          final product = productList[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: ListTile(
              leading: Image.network(
                product.image,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.image),
              ),
              title: Text(product.name),
              subtitle: Text('Code: ${product.code}\nQty: ${product.quantity}\nUnit Price: ${product.unitPrice}'),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newProduct = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddNewProductScreen()),
          );
          if (newProduct != null && newProduct is Product) {
            setState(() => productList.add(newProduct));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
