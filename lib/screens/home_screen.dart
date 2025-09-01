import 'package:flutter/material.dart';
import 'add_new_product_screen.dart';
import '../models/product.dart';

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
          ? const Center(child: Text('No products added yet'))
          : ListView.builder(
        itemCount: productList.length,
        itemBuilder: (context, index) {
          Product product = productList[index];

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
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Code: ${product.code}'),
                  Text('Quantity: ${product.quantity}'),
                  Text('Unit Price: \$${product.unitPrice}'),
                  Text('Total Price: \$${product.totalPrice}'),
                ],
              ),
              trailing: PopupMenuButton(
                onSelected: (value) async {
                  if (value == 'edit') {
                    final updatedProduct = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddNewProductScreen(product: product),
                      ),
                    );
                    if (updatedProduct != null) {
                      setState(() => productList[index] = updatedProduct);
                    }
                  } else if (value == 'delete') {
                    setState(() => productList.removeAt(index));
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(value: 'delete', child: Text('Delete')),
                ],
              ),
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
          if (newProduct != null) setState(() => productList.add(newProduct));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
