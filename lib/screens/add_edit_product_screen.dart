import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product_model.dart';
import '../cubit/product_cubit.dart';

class AddEditProductScreen extends StatefulWidget {
  final Product? product;

  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final formKey = GlobalKey<FormState>();

  final title = TextEditingController();
  final rating = TextEditingController();

  final desc = TextEditingController();
  final price = TextEditingController();

  bool isEdit = false;

  @override
  void initState() {
    super.initState();

    if (widget.product != null) {
      isEdit = true;
      title.text = widget.product!.title;
      desc.text = widget.product!.description;
      price.text = widget.product!.price.toString();
    }
  }

  void submit() async {
    if (!formKey.currentState!.validate()) return;
    final product = Product(
      id: widget.product?.id,
      title: title.text.trim(),
      description: desc.text.trim(),
      price: double.parse(price.text.trim()),
      thumbnail: widget.product?.thumbnail,
    );
    final cubit = context.read<ProductCubit>();

    if (isEdit) {
      await cubit.updateProduct(product);
      Navigator.pop(context, "Product Updated");
    } else {
      await cubit.addProduct(product);
      Navigator.pop(context, "Product Added");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          isEdit ? "Edit Product" : "Add Product",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              _buildField(title, "Title"),
              const SizedBox(height: 12),
              _buildField(desc, "Description"),
              const SizedBox(height: 12),
              _buildField(price, "Price", isNumber: true),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isEdit ? "Update Product" : "Add Product",
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      validator: (val) => val!.isEmpty ? "Enter $label" : null,
    );
  }
}
