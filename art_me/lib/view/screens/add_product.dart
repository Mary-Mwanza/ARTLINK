// import 'package:art_me/controller/product_controller.dart'; // Update to import the correct controller
import 'package:art_me/controller/product_controller2.dart';
import 'package:art_me/controller/productcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';

class ProductAdd extends StatefulWidget {
  const ProductAdd({super.key});

  @override
  _ProductAddState createState() => _ProductAddState();
}

class _ProductAddState extends State<ProductAdd> {
  final ProductController _productController = Get.put(ProductController());
  final ProductController2 _productController2 = Get.put(ProductController2());
  final _formKey = GlobalKey<FormState>();
  final String artistId = Get.arguments; // Use artistId as a string

  String _name = '';
  String _imageUrl = '';
  double _price = 0.0;
  String _description = '';
  String? _selectedCategory;
  List<String> _categories = [];

  // final ImagePicker _picker = ImagePicker();
  final artist_id = Get.arguments;

  // Function to pick an image from the gallery
  // Future<void> _pickImage() async {
  //   final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
  //   if (pickedFile != null) {
  //     setState(() {
  //       _imageUrl = pickedFile.path; // Store the image path
  //     });
  //   }
  // }

  @override
  void initState() {
    super.initState();
    _loadCategories(); // Load categories when the page is initialized
  }

  // Function to load categories based on artist ID
  Future<void> _loadCategories() async {
    final loadedCategories =
        await _productController.loadCategoriesByArtist(artistId);
    setState(() {
      _categories = loadedCategories;
    });
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      await _productController2.addProduct(
        productName: _name,
        productPrice: _price.toString(),
        productImage: _imageUrl,
        productDecription: _description,
        productCategory: _selectedCategory ?? '',
        artist_id: artist_id, // Pass artistId to addProduct
      );

      // Display message based on the controller's response
      Get.snackbar(
        'Product Status',
        _productController2.message.value ?? '',
        backgroundColor: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      // Reset form if product is added successfully
      if (_productController2.message.value != null) {
        _formKey.currentState!.reset();
        setState(() {
          _imageUrl = '';
          _selectedCategory = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Product'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Material(
                borderRadius: BorderRadius.circular(6.0),
                color: Colors.grey[200],
                child: TextFormField(
                  decoration: const InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      labelText: ' Product Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a product name';
                    }
                    return null;
                  },
                  onSaved: (value) => _name = value!,
                ),
              ),
              const SizedBox(height: 10),
              // GestureDetector(
              //   onTap: , // Call image picker on tap
              //   child: Container(
              //     width: double.infinity,
              //     height: 200,
              //     decoration: BoxDecoration(
              //       border: Border.all(color: Colors.grey),
              //       borderRadius: BorderRadius.circular(8.0),
              //     ),
              //     child: _imageUrl.isEmpty
              //         ? const Center(child: Text('Tap to select an image'))
              //         : Image.file(
              //             File(_imageUrl),
              //             fit: BoxFit.cover,
              //           ),
              //   ),
              // ),
              const SizedBox(height: 10),
              Material(
                borderRadius: BorderRadius.circular(6.0),
                color: Colors.grey[200],
                child: TextFormField(
                  decoration: const InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      labelText: ' Price'),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a price';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Please enter a valid number';
                    }
                    return null;
                  },
                  onSaved: (value) => _price = double.parse(value!),
                ),
              ),
              const SizedBox(height: 10),
              Material(
                borderRadius: BorderRadius.circular(6.0),
                color: Colors.grey[200],
                child: TextFormField(
                  decoration: const InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      labelText: ' Description'),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a description';
                    }
                    return null;
                  },
                  onSaved: (value) => _description = value!,
                ),
              ),
              const SizedBox(height: 16),
              // Dropdown to select category
              Material(
                borderRadius: BorderRadius.circular(6.0),
                color: Colors.grey[200],
                child: DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      labelText: ' Select Category'),
                  value: _selectedCategory,
                  items: _categories
                      .map((category) => DropdownMenuItem<String>(
                            value: category,
                            child: Text(category),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Please select a category';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 20),
              Obx(() => _productController2.isLoading.value
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _submitForm,
                      child: const Text('Add Product'),
                    )),
            ],
          ),
        ),
      ),
    );
  }
}
