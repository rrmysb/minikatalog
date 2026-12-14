import 'package:flutter/material.dart';
import '../data/product_repository.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final List<CartItem> cartItems;
  final void Function(Product) onAddToCart;

  const HomeScreen({
    super.key,
    required this.cartItems,
    required this.onAddToCart,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProductRepository _repository = ProductRepository();
  final TextEditingController _searchController = TextEditingController();

  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = true;

  String _selectedCategory = 'Tümü';
  String _selectedBrand = 'Tüm Markalar';
  String _selectedPriceRange = 'Tüm Fiyatlar';
  String _sortBy = 'Varsayılan';

  final List<String> _categories = ['Tümü', 'Telefon', 'Televizyon', 'Aksesuar'];
  final List<String> _brands = ['Tüm Markalar', 'Apple', 'Samsung', 'LG'];
  final List<String> _priceRanges = [
    'Tüm Fiyatlar',
    '€0 - €500',
    '€500 - €2000',
    '€2000+',
  ];
  final List<String> _sortOptions = [
    'Varsayılan',
    'Fiyat: Düşükten Yükseğe',
    'Fiyat: Yüksekten Düşüğe',
  ];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final products = await _repository.fetchProducts();
    setState(() {
      _allProducts = products;
      _filteredProducts = products;
      _isLoading = false;
    });
  }

  void _applyFilters() {
    final query = _searchController.text.toLowerCase().trim();

    List<Product> result = _allProducts.where((product) {
      final matchesSearch = query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.subtitle.toLowerCase().contains(query) ||
          product.brand.toLowerCase().contains(query);

      final matchesCategory =
          _selectedCategory == 'Tümü' || product.category == _selectedCategory;

      final matchesBrand =
          _selectedBrand == 'Tüm Markalar' || product.brand == _selectedBrand;

      bool matchesPrice = true;
      if (_selectedPriceRange == '€0 - €500') {
        matchesPrice = product.price <= 500;
      } else if (_selectedPriceRange == '€500 - €2000') {
        matchesPrice = product.price > 500 && product.price <= 2000;
      } else if (_selectedPriceRange == '€2000+') {
        matchesPrice = product.price > 2000;
      }

      return matchesSearch && matchesCategory && matchesBrand && matchesPrice;
    }).toList();

    if (_sortBy == 'Fiyat: Düşükten Yükseğe') {
      result.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sortBy == 'Fiyat: Yüksekten Düşüğe') {
      result.sort((a, b) => b.price.compareTo(a.price));
    }

    setState(() {
      _filteredProducts = result;
    });
  }

  int get _totalCartCount =>
      widget.cartItems.fold(0, (sum, item) => sum + item.quantity);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TechStore',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Teknoloji ürünlerini keşfet.',
                        style: TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.shopping_bag_outlined,
                          size: 28,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, '/cart')
                              .then((_) => setState(() {}));
                        },
                      ),
                      if (_totalCartCount > 0)
                        Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.blueAccent,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '$_totalCartCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => _applyFilters(),
                  decoration: const InputDecoration(
                    hintText: 'Ürün veya marka ara...',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = _selectedCategory == category;
                    return ChoiceChip(
                      label: Text(
                        category,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : Colors.black87,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: Colors.black,
                      backgroundColor: const Color(0xFFF3F4F6),
                      side: BorderSide.none,
                      onSelected: (_) {
                        setState(() => _selectedCategory = category);
                        _applyFilters();
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildDropdown(
                      value: _selectedBrand,
                      items: _brands,
                      icon: Icons.verified_outlined,
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _selectedBrand = val);
                          _applyFilters();
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    _buildDropdown(
                      value: _selectedPriceRange,
                      items: _priceRanges,
                      icon: Icons.euro,
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _selectedPriceRange = val);
                          _applyFilters();
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    _buildDropdown(
                      value: _sortBy,
                      items: _sortOptions,
                      icon: Icons.sort,
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _sortBy = val);
                          _applyFilters();
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${_filteredProducts.length} ürün listeleniyor',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _filteredProducts.isEmpty
                        ? const Center(
                            child: Text(
                              'Seçilen filtrelere uygun ürün bulunamadı.',
                              style: TextStyle(color: Colors.grey),
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.only(bottom: 16),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.72,
                              crossAxisSpacing: 14,
                              mainAxisSpacing: 14,
                            ),
                            itemCount: _filteredProducts.length,
                            itemBuilder: (context, index) {
                              final product = _filteredProducts[index];
                              return ProductCard(
                                product: product,
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    '/detail',
                                    arguments: ProductDetailArguments(
                                      product: product,
                                      onAddToCart: widget.onAddToCart,
                                    ),
                                  ).then((_) => setState(() {}));
                                },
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

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required IconData icon,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 34,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down, size: 16),
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 14, color: Colors.black54),
                  const SizedBox(width: 4),
                  Text(item),
                ],
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}