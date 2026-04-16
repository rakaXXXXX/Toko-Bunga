import 'package:flutter/material.dart';
import '../screens/home_screens.dart';
import '../screens/catalog_screen.dart';
import '../screens/chat_screen.dart';
import '../screens/cart_screen.dart';

class BottomNavbar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onIndexChanged;

  const BottomNavbar({
    super.key,
    this.currentIndex = 0,
    required this.onIndexChanged,
  });

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  late int _currentIndex;
  int _hoverIndex = -1;

  // Removed _pages list - handled by parent

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex;
  }

  void _onNavTapped(int index) {
    if (index == _currentIndex) return;

    widget.onIndexChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    const Color activeColor = Color(0xFF8E73C9);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home_rounded, "Home", 0, activeColor),
          _buildNavItem(Icons.menu_book_rounded, "Catalog", 1, activeColor),
          _buildNavItem(Icons.chat_bubble_rounded, "Chat", 2, activeColor),
          _buildNavItem(Icons.shopping_cart_rounded, "Cart", 3, activeColor),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    int index,
    Color activeColor,
  ) {
    final bool isActive = index == _currentIndex;
    final bool isHovering = index == _hoverIndex;

    final Color color = isActive || isHovering
        ? activeColor
        : Colors.grey.shade600;
    final double scale = (isActive || isHovering) ? 1.25 : 1.0;

    return MouseRegion(
      onEnter: (_) => setState(() => _hoverIndex = index),
      onExit: (_) => setState(() => _hoverIndex = -1),
      child: GestureDetector(
        onTap: () => _onNavTapped(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                duration: const Duration(milliseconds: 200),
                scale: scale,
                curve: Curves.easeOutBack,
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  color: color,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  fontSize: 13,
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
