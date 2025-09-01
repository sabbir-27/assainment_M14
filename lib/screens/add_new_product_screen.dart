import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../widgets/snackbar_message.dart';

class AddNewProductScreen extends StatefulWidget {
  final Product? product;

  const AddNewProductScreen({super.key, this.product});

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<AddNewProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _unitPriceController = TextEditingController();
  final TextEditingController _imageController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _nameController.text = widget.product!.name;
      _codeController.text = widget.product!.code.toString();
      _quantityController.text = widget.product!.quantity.toString();
      _unitPriceController.text = widget.product!.unitPrice.toString();
      _imageController.text = widget.product!.image;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _quantityController.dispose();
    _unitPriceController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  Widget _buildTextField(TextEditingController controller, String label, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) return 'Enter $label';
          if (isNumber && int.tryParse(value.trim()) == null) return '$label must be a number';
          return null;
        },
      ),
    );
  }

  Future<void> _submitProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    int quantity = int.parse(_quantityController.text.trim());
    int unitPrice = int.parse(_unitPriceController.text.trim());
    int totalPrice = quantity * unitPrice;

    Product newProduct = Product(
      id: widget.product?.id ?? '',
      name: _nameController.text.trim(),
      code: int.parse(_codeController.text.trim()),
      image: _imageController.text.trim(),
      quantity: quantity,
      unitPrice: unitPrice,
      totalPrice: totalPrice,
    );

    try {
      Uri uri = Uri.parse('http://35.73.30.144:2008/api/v1/CreateProduct');
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(newProduct.toJson()),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded['status'] == 'success') {
          showSnackBarMessage(context, 'Product saved successfully');
          Navigator.pop(context, newProduct);
        } else {
          showSnackBarMessage(context, decoded['data']?.toString() ?? 'Error');
        }
      } else {
        showSnackBarMessage(context, 'Error: ${response.statusCode}');
      }
    } catch (e) {
      showSnackBarMessage(context, 'Exception: $e');
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product == null ? 'Add Product' : 'Update Product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(_nameController, 'Product Name'),
              _buildTextField(_codeController, 'Product Code', isNumber: true),
              _buildTextField(_quantityController, 'Quantity', isNumber: true),
              _buildTextField(_unitPriceController, 'Unit Price', isNumber: true),
              _buildTextField(_imageController, 'Image URL'),
              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : FilledButton(
                onPressed: _submitProduct,
                child: Text(widget.product == null ? 'Add Product' : 'Update Product'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
