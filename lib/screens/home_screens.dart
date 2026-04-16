import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';
import '../widgets/popularity_carousel.dart';
import 'catalog_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final Color primaryPurple = const Color(0xFF8E73C9);

  late final PageController _pageController;

  int selectedTab = 0;
  int selectedCategory = 0;

  final List<String> tabs = ["Wedding", "Decor", "Gift"];

  final List<Map<String, String>> categories = [
    {"label": "All", "img": ""},
    {"label": "Bouquet", "img": "assets/images/bouqet.png"},
    {"label": "Table", "img": "assets/images/tables.png"},
    {"label": "Aisle", "img": "assets/images/aisle.png"},
    {"label": "Accessories", "img": "assets/images/accesories.png"},
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F8),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "FLORIST",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 3,
                        color: Colors.grey[900],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Welcome!",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.person_outline, size: 28),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Profile clicked")),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: List.generate(
                      tabs.length,
                      (i) => _buildTopTab(tabs[i], i == selectedTab, i),
                    ),
                  ),
                  const SizedBox(height: 18),

                  _buildNeedHelpBanner(),
                  const SizedBox(height: 16),
                  _buildCategoryBar(),
                  const SizedBox(height: 14),
                ],
              ),
            ),

            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => selectedTab = index);
                },
                children: [
                  _buildTabContent("Wedding"),
                  _buildTabContent("Decor"),
                  _buildTabContent("Gift"),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavbar(
        currentIndex: 0,
        onIndexChanged: (index) {},
      ),
    );
  }

  Widget _buildTopTab(String text, bool active, int index) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: GestureDetector(
        onTap: () {
          setState(() => selectedTab = index);
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: active ? primaryPurple : Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: active ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNeedHelpBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: primaryPurple,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Need help?",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Make an appointment or chat with us.",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Schedule clicked")));
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white30),
              ),
              child: const Icon(
                Icons.calendar_today_outlined,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBar() {
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, idx) {
          final cat = categories[idx];
          final bool isSelected = idx == selectedCategory;

          if (idx == 0) {
            return _buildAllCategoryItem(isSelected, idx);
          }

          return _buildThumbnailCategory(
            cat['img']!,
            cat['label']!,
            isSelected,
            idx,
          );
        },
      ),
    );
  }

  Widget _buildAllCategoryItem(bool isSelected, int idx) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _onCategoryTap(idx),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 66,
            height: 66,
            decoration: BoxDecoration(
              color: isSelected ? primaryPurple : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.grid_view,
              color: isSelected ? Colors.white : primaryPurple,
              size: 28,
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text("All", style: TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildThumbnailCategory(
    String imageUrl,
    String label,
    bool isSelected,
    int idx,
  ) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _onCategoryTap(idx),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 66,
            height: 66,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(imageUrl),
                fit: BoxFit.cover,
              ),
              border: isSelected
                  ? Border.all(color: primaryPurple, width: 2)
                  : null,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  void _onCategoryTap(int index) {
    setState(() => selectedCategory = index);
    final label = categories[index]['label'] ?? 'All';
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) {
          var catalogScreen = CatalogScreen(selectedCategory: label);
          return catalogScreen;
        },
      ),
    );
  }

  Widget _buildTabContent(String label) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label Collection",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          const PopularityCarousel(),
        ],
      ),
    );
  }
}
