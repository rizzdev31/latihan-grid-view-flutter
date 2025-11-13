import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toko Produk',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      home: const ProductLandingPage(),
    );
  }
}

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
}

class ProductLandingPage extends StatefulWidget {
  const ProductLandingPage({Key? key}) : super(key: key);

  @override
  State<ProductLandingPage> createState() => _ProductLandingPageState();
}

class _ProductLandingPageState extends State<ProductLandingPage> {
  late List<Product> products;
  late List<Product> filteredProducts;
  String selectedCategory = 'Semua';

  @override
  void initState() {
    super.initState();
    products = _getMockProducts();
    filteredProducts = products;
  }

  List<Product> _getMockProducts() {
    return [
      Product(
        id: '1',
        name: 'Laptop Pro Max',
        price: 15999999,
        image: 'assets/images/products/laptop.png',
        category: 'Elektronik',
        description: 'Laptop gaming terbaik dengan performa maksimal',
        rating: 4.8,
        reviews: 256,
        stock: 15,
      ),
      Product(
        id: '2',
        name: 'Smartphone Ultra',
        price: 8999999,
        image: 'assets/images/products/phone.png',
        category: 'Elektronik',
        description: 'Smartphone flagship dengan kamera 200MP',
        rating: 4.7,
        reviews: 512,
        stock: 42,
      ),
      Product(
        id: '3',
        name: 'Headphone Wireless',
        price: 1299999,
        image: 'assets/images/products/headphone.png',
        category: 'Audio',
        description: 'Headphone premium dengan noise cancellation',
        rating: 4.6,
        reviews: 1024,
        stock: 89,
      ),
      Product(
        id: '4',
        name: 'Tablet Pro',
        price: 4999999,
        image: 'assets/images/products/tablet.png',
        category: 'Elektronik',
        description: 'Tablet 12 inch dengan layar OLED',
        rating: 4.9,
        reviews: 342,
        stock: 28,
      ),
      Product(
        id: '5',
        name: 'Smart Watch',
        price: 2499999,
        image: 'assets/images/products/watch.png',
        category: 'Wearable',
        description: 'Jam tangan pintar dengan GPS terintegrasi',
        rating: 4.5,
        reviews: 678,
        stock: 156,
      ),
      Product(
        id: '6',
        name: 'Camera Mirrorless',
        price: 12999999,
        image: 'assets/images/products/camera.png',
        category: 'Fotografi',
        description: 'Kamera profesional 45MP dengan video 8K',
        rating: 4.9,
        reviews: 189,
        stock: 12,
      ),
      Product(
        id: '7',
        name: 'Keyboard Mechanical',
        price: 899999,
        image: 'assets/images/products/keyboard.png',
        category: 'Aksesori',
        description: 'Keyboard gaming RGB dengan switch mekanis',
        rating: 4.7,
        reviews: 723,
        stock: 234,
      ),
      Product(
        id: '8',
        name: 'Mouse Gaming',
        price: 599999,
        image: 'assets/images/products/mouse.png',
        category: 'Aksesori',
        description: 'Mouse presisi tinggi untuk gaming profesional',
        rating: 4.6,
        reviews: 891,
        stock: 312,
      ),
      Product(
        id: '9',
        name: 'Monitor Gaming 4K',
        price: 5999999,
        image: 'assets/images/products/monitor.png',
        category: 'Elektronik',
        description: 'Monitor 32 inch 4K 144Hz dengan panel IPS',
        rating: 4.8,
        reviews: 456,
        stock: 34,
      ),
      Product(
        id: '10',
        name: 'External SSD 2TB',
        price: 1899999,
        image: 'assets/images/products/ssd.png',
        category: 'Aksesori',
        description: 'SSD eksternal 2TB USB-C dengan kecepatan tinggi',
        rating: 4.7,
        reviews: 567,
        stock: 102,
      ),
    ];
  }

  void _filterByCategory(String category) {
    setState(() {
      selectedCategory = category;
      if (category == 'Semua') {
        filteredProducts = products;
      } else {
        filteredProducts =
            products.where((p) => p.category == category).toList();
      }
    });
  }

  String _formatPrice(double price) {
    if (price >= 1000000) {
      return 'Rp${(price / 1000000).toStringAsFixed(1)}JT';
    } else if (price >= 1000) {
      return 'Rp${(price / 1000).toStringAsFixed(0)}K';
    }
    return 'Rp${price.toStringAsFixed(0)}';
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final crossAxisCount = isMobile
        ? 2
        : (MediaQuery.of(context).size.width < 1200 ? 3 : 4);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          '🛍️ Toko Produk',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${filteredProducts.length} Produk',
                  style: TextStyle(
                    color: Colors.blue[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Category ListView
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 8),
              child: SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    'Semua',
                    'Elektronik',
                    'Audio',
                    'Wearable',
                    'Fotografi',
                    'Aksesori'
                  ]
                      .map((category) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: FilterChip(
                              selected: selectedCategory == category,
                              label: Text(category),
                              onSelected: (_) =>
                                  _filterByCategory(category),
                              backgroundColor: Colors.white,
                              selectedColor: Colors.blue,
                              labelStyle: TextStyle(
                                color: selectedCategory == category
                                    ? Colors.white
                                    : Colors.grey[700],
                                fontWeight: FontWeight.w600,
                              ),
                              side: BorderSide(
                                color: selectedCategory == category
                                    ? Colors.blue
                                    : Colors.grey[300]!,
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ),
            ),
          ),
          // GridView Products
          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = filteredProducts[index];
                  return ProductCard(
                    product: product,
                    onTap: () => _showProductDetail(context, product),
                    formatPrice: _formatPrice,
                  );
                },
                childCount: filteredProducts.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showProductDetail(BuildContext context, Product product) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              product.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text(
                  '${product.rating} (${product.reviews} reviews)',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              _formatPrice(product.price),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue[600],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${product.name} ditambahkan ke keranjang'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Tambah ke Keranjang',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  final Product product;
  final VoidCallback onTap;
  final String Function(double) formatPrice;

  const ProductCard({
    Key? key,
    required this.product,
    required this.onTap,
    required this.formatPrice,
  }) : super(key: key);

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isHovered ? 0.15 : 0.08),
                blurRadius: isHovered ? 20 : 12,
                offset: isHovered ? const Offset(0, 8) : const Offset(0, 4),
                spreadRadius: isHovered ? 2 : 0,
              ),
            ],
          ),
          child: Material(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
            child: Stack(
              children: [
                // Background Gradient
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.blue.withOpacity(0.05),
                        Colors.purple.withOpacity(0.05),
                      ],
                    ),
                  ),
                ),
                // Product Content
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image Container
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.grey[100],
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(
                                Icons.image_not_supported_outlined,
                                size: 48,
                                color: Colors.grey[300],
                              ),
                              Positioned.fill(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    widget.product.image,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) {
                                      return Center(
                                        child: Icon(
                                          Icons.image_not_supported_outlined,
                                          size: 48,
                                          color: Colors.grey[300],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Category Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          widget.product.category,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue[700],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Product Name
                      Text(
                        widget.product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Rating & Price
                      Row(
                        children: [
                          Icon(Icons.star,
                              color: Colors.amber, size: 14),
                          const SizedBox(width: 2),
                          Text(
                            widget.product.rating.toString(),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Price
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.formatPrice(widget.product.price),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[600],
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(6),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blue.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.shopping_cart,
                              color: Colors.white,
                              size: 16,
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
        ),
      ),
    );
  }
}