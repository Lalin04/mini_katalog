import 'package:flutter/material.dart';
import '../data/product_data.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> _products = [];
  String _sortBy = 'default';

  @override
  void initState() {
    super.initState();
    _products = ProductData.getAllProducts();
  }

  void _sortProducts(String sortBy) {
    setState(() {
      _sortBy = sortBy;
      switch (sortBy) {
        case 'price_asc':
          _products.sort((a, b) => a.price.compareTo(b.price));
          break;
        case 'price_desc':
          _products.sort((a, b) => b.price.compareTo(a.price));
          break;
        case 'rating':
          _products.sort((a, b) => b.rating.compareTo(a.rating));
          break;
        case 'name':
          _products.sort((a, b) => a.name.compareTo(b.name));
          break;
        default:
          _products = ProductData.getAllProducts();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tüm Ürünler'),
        actions: [
          PopupMenuButton<String>(
            onSelected: _sortProducts,
            icon: const Icon(Icons.sort_rounded),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'default',
                child: Text('Varsayılan'),
              ),
              const PopupMenuItem(
                value: 'price_asc',
                child: Text('Fiyat: Düşükten Yükseğe'),
              ),
              const PopupMenuItem(
                value: 'price_desc',
                child: Text('Fiyat: Yüksekten Düşüğe'),
              ),
              const PopupMenuItem(
                value: 'rating',
                child: Text('En Yüksek Puan'),
              ),
              const PopupMenuItem(
                value: 'name',
                child: Text('İsme Göre (A-Z)'),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: _products.length,
          itemBuilder: (context, index) {
            final product = _products[index];
            return ProductCard(
              product: product,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/detail',
                  arguments: {'productId': product.id},
                );
              },
              onAddToCart: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} sepete eklendi!'),
                    backgroundColor: AppTheme.primaryColor,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}