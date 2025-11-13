// File: lib/services/product_loader.dart

import 'package:flutter/services.dart';
import 'package:yaml/yaml.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final String image;
  final String category;
  final String description;
  final double rating;
  final int reviews;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    required this.description,
    this.rating = 0.0,
    this.reviews = 0,
    this.stock = 0,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      price: (json['price'] is int)
          ? (json['price'] as int).toDouble()
          : (json['price'] as double?) ?? 0.0,
      image: json['image']?.toString() ?? 'assets/images/default.png',
      category: json['category']?.toString() ?? 'Umum',
      description: json['description']?.toString() ?? '',
      rating: (json['rating'] is int)
          ? (json['rating'] as int).toDouble()
          : (json['rating'] as double?) ?? 0.0,
      reviews: (json['reviews'] as int?) ?? 0,
      stock: (json['stock'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'image': image,
        'category': category,
        'description': description,
        'rating': rating,
        'reviews': reviews,
        'stock': stock,
      };

  @override
  String toString() => 'Product(id: $id, name: $name, price: $price)';
}

class ProductLoaderService {
  static const String _productsYamlPath = 'assets/data/products.yaml';

  /// Load semua produk dari file YAML
  static Future<List<Product>> loadAllProducts() async {
    try {
      final yamlString = await rootBundle.loadString(_productsYamlPath);
      final yamlData = loadYaml(yamlString);

      if (yamlData['products'] == null) {
        throw Exception('Format YAML tidak valid: tidak ada key "products"');
      }

      final productList = yamlData['products'] as YamlList;
      final products = <Product>[];

      for (var item in productList) {
        final productMap = Map<String, dynamic>.from(item as YamlMap);
        products.add(Product.fromJson(productMap));
      }

      return products;
    } catch (e) {
      print('Error loading products: $e');
      return [];
    }
  }

  /// Load produk berdasarkan kategori
  static Future<List<Product>> loadProductsByCategory(String category) async {
    final allProducts = await loadAllProducts();
    if (category == 'Semua') {
      return allProducts;
    }
    return allProducts
        .where((product) =>
            product.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  /// Load produk dengan filter
  static Future<List<Product>> loadProductsWithFilter({
    String? category,
    double? minPrice,
    double? maxPrice,
    double? minRating,
  }) async {
    var products = await loadAllProducts();

    if (category != null && category != 'Semua') {
      products = products
          .where((p) => p.category.toLowerCase() == category.toLowerCase())
          .toList();
    }

    if (minPrice != null) {
      products = products.where((p) => p.price >= minPrice).toList();
    }

    if (maxPrice != null) {
      products = products.where((p) => p.price <= maxPrice).toList();
    }

    if (minRating != null) {
      products = products.where((p) => p.rating >= minRating).toList();
    }

    return products;
  }

  /// Search produk berdasarkan nama atau deskripsi
  static Future<List<Product>> searchProducts(String query) async {
    final allProducts = await loadAllProducts();
    final lowerQuery = query.toLowerCase();

    return allProducts
        .where((product) =>
            product.name.toLowerCase().contains(lowerQuery) ||
            product.description.toLowerCase().contains(lowerQuery) ||
            product.category.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Get kategori unik dari semua produk
  static Future<List<String>> getUniqueCategories() async {
    final products = await loadAllProducts();
    final categories = <String>{'Semua'};

    for (var product in products) {
      categories.add(product.category);
    }

    return categories.toList()..sort();
  }

  /// Sort produk
  static Future<List<Product>> sortProducts({
    required SortType sortType,
    bool ascending = true,
  }) async {
    final products = await loadAllProducts();

    switch (sortType) {
      case SortType.price:
        products.sort((a, b) {
          final comparison = a.price.compareTo(b.price);
          return ascending ? comparison : -comparison;
        });
        break;
      case SortType.rating:
        products.sort((a, b) {
          final comparison = a.rating.compareTo(b.rating);
          return ascending ? comparison : -comparison;
        });
        break;
      case SortType.name:
        products.sort((a, b) {
          final comparison = a.name.compareTo(b.name);
          return ascending ? comparison : -comparison;
        });
        break;
      case SortType.newest:
        // Assuming ID atau position menunjukkan produk terbaru
        products.sort((a, b) {
          final comparison = a.id.compareTo(b.id);
          return ascending ? -comparison : comparison;
        });
        break;
    }

    return products;
  }

  /// Get produk dengan stok tersedia
  static Future<List<Product>> getAvailableProducts() async {
    final products = await loadAllProducts();
    return products.where((product) => product.stock > 0).toList();
  }

  /// Get produk trending (rating tinggi & banyak review)
  static Future<List<Product>> getTrendingProducts() async {
    final products = await loadAllProducts();
    products.sort((a, b) {
      final scoreA = a.rating * a.reviews;
      final scoreB = b.rating * b.reviews;
      return scoreB.compareTo(scoreA);
    });
    return products.take(6).toList();
  }
}

enum SortType { price, rating, name, newest }