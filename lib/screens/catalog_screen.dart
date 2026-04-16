import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'details_screens.dart';
import 'home_screens.dart';
import '../widgets/bottom_navbar.dart';

class CatalogScreen extends StatefulWidget {
  final String selectedCategory;
  const CatalogScreen({super.key, required this.selectedCategory});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = "";

  String _selectedCategory = "All";
  RangeValues _priceRange = const RangeValues(50, 500);
  String _sortBy = "Newest";

  final List<Map<String, dynamic>> _products = [
    {
      "name": "Impression",
      "price": 85,
      "image": "assets/images/popularity.png",
      "category": "Roses",
      "hover": false,
    },
    {
      "name": "Authentic",
      "price": 60,
      "image": "assets/images/popularity 2.png",
      "category": "Lilies",
      "hover": false,
    },
    {
      "name": "Spark",
      "price": 90,
      "image": "assets/images/gift.jpg",
      "category": "Tulips",
      "hover": false,
    },
    {
      "name": "Magic",
      "price": 75,
      "image": "assets/images/decor.png",
      "category": "Roses",
      "hover": false,
    },
    {
      "name": "White",
      "price": 75,
      "image": "assets/images/gift.jpg",
      "category": "Orchids",
      "hover": false,
    },
    {
      "name": "Soft",
      "price": 60,
      "image": "assets/images/popularity 2.png",
      "category": "Tulips",
      "hover": false,
    },
  ];

  final List<Map<String, dynamic>> _cart = [];

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF8E73C9);

    List<Map<String, dynamic>> filteredProducts = _products.where((product) {
      bool matchesCategory =
          _selectedCategory == "All" ||
          product["category"] == _selectedCategory;
      bool matchesSearch = product["name"].toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      bool matchesPrice =
          product["price"] >= _priceRange.start &&
          product["price"] <= _priceRange.end;
      return matchesCategory && matchesSearch && matchesPrice;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black87,
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          },
        ),
        title: !_isSearching
            ? const Text(
                "Bridal Bouquet",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              )
            : _buildSearchField(),
        actions: [
          if (!_isSearching)
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black87),
              onPressed: () {
                setState(() {
                  _isSearching = true;
                });
              },
            )
          else
            IconButton(
              icon: const Icon(Icons.close, color: Colors.black87),
              onPressed: () {
                setState(() {
                  _isSearching = false;
                  _searchQuery = "";
                  _searchController.clear();
                });
              },
            ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Catalog",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                IconButton(
                  onPressed: _showFilterModal,
                  icon: const Icon(Icons.tune, size: 22, color: Colors.black54),
                ),
              ],
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                bool isInCart = _cart.contains(product);
                return GestureDetector(
                  onTapDown: (_) => setState(() => product["hover"] = true),
                  onTapUp: (_) => setState(() => product["hover"] = false),
                  onTapCancel: () => setState(() => product["hover"] = false),
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(product: product),
                      ),
                    );
                    if (result != null && result["product"] != null) {
                      setState(() {
                        _cart.add(result["product"]);
                      });
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12.withOpacity(0.05),
                          blurRadius: product["hover"] == true ? 12 : 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(18),
                          ),
                          child: Image.asset(
                            product["image"],
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product["name"],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "\$${product["price"]}",
                                style: const TextStyle(
                                  color: Color(0xFF8E73C9),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: IconButton(
                                  icon: Icon(
                                    isInCart
                                        ? Icons.shopping_cart
                                        : Icons.add_shopping_cart_rounded,
                                    size: 20,
                                    color: isInCart
                                        ? primaryPurple
                                        : Colors.purple[500],
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      int existingIndex = _cart.indexWhere(
                                        (item) =>
                                            item["name"] == product["name"],
                                      );
                                      if (existingIndex != -1) {
                                        if (!_cart[existingIndex].containsKey(
                                          "quantity",
                                        )) {
                                          _cart[existingIndex]["quantity"] = 0;
                                        }
                                        _cart[existingIndex]["quantity"] += 1;
                                      } else {
                                        final newProduct =
                                            Map<String, dynamic>.from(product);
                                        newProduct["quantity"] = 1;
                                        _cart.add(newProduct);
                                      }
                                    });

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "${product["name"]} added to cart 🛒",
                                        ),
                                        duration: const Duration(seconds: 1),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavbar(
        currentIndex: 1,
        onIndexChanged: (index) {},
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF8E73C9),
        child: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CartScreen(cart: _cart)),
          );
        },
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      cursorColor: const Color(0xFF8E73C9),
      decoration: const InputDecoration(
        hintText: "Search...",
        border: InputBorder.none,
        hintStyle: TextStyle(color: Colors.black38),
      ),
      style: const TextStyle(color: Colors.black87, fontSize: 16),
      onChanged: (value) {
        setState(() => _searchQuery = value);
      },
    );
  }

  void _showFilterModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const Text(
                      "Filter Options",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    const Text(
                      "Category",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: ["All", "Roses", "Lilies", "Tulips", "Orchids"]
                          .map(
                            (category) => ChoiceChip(
                              label: Text(category),
                              selected: _selectedCategory == category,
                              selectedColor: const Color(0xFF8E73C9),
                              labelStyle: TextStyle(
                                color: _selectedCategory == category
                                    ? Colors.white
                                    : Colors.black87,
                              ),
                              onSelected: (bool selected) {
                                setModalState(() {
                                  _selectedCategory = selected
                                      ? category
                                      : _selectedCategory;
                                });
                              },
                            ),
                          )
                          .toList(),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      "Price Range (\$)",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    RangeSlider(
                      activeColor: const Color(0xFF8E73C9),
                      values: _priceRange,
                      min: 0,
                      max: 1000,
                      divisions: 20,
                      labels: RangeLabels(
                        "\$${_priceRange.start.round()}",
                        "\$${_priceRange.end.round()}",
                      ),
                      onChanged: (values) {
                        setModalState(() => _priceRange = values);
                      },
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Sort By",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    DropdownButton<String>(
                      isExpanded: true,
                      value: _sortBy,
                      items:
                          [
                                "Newest",
                                "Oldest",
                                "Price: Low to High",
                                "Price: High to Low",
                              ]
                              .map(
                                (sortOption) => DropdownMenuItem(
                                  value: sortOption,
                                  child: Text(sortOption),
                                ),
                              )
                              .toList(),
                      onChanged: (value) {
                        setModalState(() => _sortBy = value!);
                      },
                    ),

                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF8E73C9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          setState(() {});
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Filter applied: $_selectedCategory | $_sortBy | ${_priceRange.start.round()} - ${_priceRange.end.round()}",
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          "Apply Filter",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
