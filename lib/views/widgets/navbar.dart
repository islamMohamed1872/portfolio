import 'package:flutter/material.dart';

class AnimatedNavBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AnimatedNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  State<AnimatedNavBar> createState() => _AnimatedNavBarState();
}

class _AnimatedNavBarState extends State<AnimatedNavBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _hoveredIndex = -1;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        color: const Color(0xFF141A35).withOpacity(0.8),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00B4AB).withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildNavItem(Icons.home_rounded, 'Home', 0, screenWidth),
            _buildNavItem(Icons.person_rounded, 'Profile', 1, screenWidth),
            _buildNavItem(Icons.work_rounded, 'Projects', 2, screenWidth),
            _buildNavItem(Icons.mail_rounded, 'Contact', 3, screenWidth),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
      IconData icon, String label, int index, double screenWidth) {
    final isMobile = screenWidth < 600;
    final isSelected = widget.currentIndex == index;
    final isHovered = _hoveredIndex == index;

    const baseColor = Color(0xFF00B4AB);
    const secondaryColor = Color(0xFF02569B);

    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredIndex = index),
      onExit: (_) => setState(() => _hoveredIndex = -1),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          _controller.forward(from: 0);
          widget.onTap(index);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: EdgeInsets.symmetric(
            horizontal: isSelected ? 20 : 14,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            gradient: isSelected
                ? const LinearGradient(colors: [baseColor, secondaryColor])
                : isHovered
                ? LinearGradient(colors: [
              baseColor.withOpacity(0.4),
              secondaryColor.withOpacity(0.4)
            ])
                : null,
            color: !isSelected && !isHovered
                ? Colors.white.withOpacity(0.05)
                : null,
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: baseColor.withOpacity(0.6),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ]
                : [],
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: isMobile ? 22 : 24),
              if (!isMobile)
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  child: isSelected
                      ? Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text(
                      label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                      : const SizedBox.shrink(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
