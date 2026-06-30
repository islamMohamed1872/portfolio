import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:portfolio/views/home/widgets/title_card.dart';
import '../../services/responsive_helper.dart';
import '../projects/project_details_page.dart';
import '../widgets/animated_background.dart';
import '../widgets/glass_card.dart';
import '../widgets/navbar.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _rotateController;
  late AnimationController _glowController;
  int _navIndex = 0;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);
    _rotateController = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();
    _glowController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _rotateController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ParticlesBackground(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeroSection(),
                  _buildAboutSection(),
                  _buildSkillsSection(),
                  _buildProjectsPreview(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Center(
                child: AnimatedNavBar(
                  currentIndex: _navIndex,
                  onTap: (index) {
                    setState(() => _navIndex = index);
                    if (index == 0) Navigator.pushNamed(context, '/');
                    if (index == 1) Navigator.pushNamed(context, '/profile');
                    if (index == 2) Navigator.pushNamed(context, '/projects');
                    if (index == 3) Navigator.pushNamed(context, '/contact');
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 HERO SECTION
  Widget _buildHeroSection() {
    final isMobile = Responsive.isMobile(context);

    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 🌀 Animated particles background
          const ParticlesBackground(child: SizedBox()),

          // 🎨 Dark gradient overlay for consistency
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0A0E27),
                  Color(0xFF141A35),
                ],
              ),
            ),
          ),

          // 🖼️ Logo in the background (softly visible)
          Positioned(
            top: 20,
            left: 20,
            child: IgnorePointer(
              child: Center(
                child: Opacity(
                  opacity: 0.3, // control visibility (0.05–0.15 looks elegant)
                  child: Transform.scale(
                    scale: isMobile ? 1.8 : 2.5,
                    child: Image.asset(
                      "assets/images/logo.png", // your logo path
                      width: 30,
                      height: 30,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 👤 Foreground content (profile, name, buttons)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Profile Circle Glow Animation
                AnimatedBuilder(
                  animation: _floatController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(
                          0, math.sin(_floatController.value * math.pi * 2) * 20),
                      child: child,
                    );
                  },
                  child: AnimatedBuilder(
                    animation: _glowController,
                    builder: (context, child) {
                      return Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00B4AB)
                                  .withOpacity(_glowController.value * 0.5),
                              blurRadius: 50 + _glowController.value * 20,
                              spreadRadius: 15 + _glowController.value * 5,
                            ),
                          ],
                        ),
                        child: child,
                      );
                    },
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFF02569B), Color(0xFF00B4AB)],
                        ),
                        border: Border.all(
                            color: Colors.white.withOpacity(0.2), width: 3),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          "assets/images/my_image.jpeg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                // 🔹 Text Animation (Name + Role)
                TweenAnimationBuilder(
                  duration: const Duration(seconds: 2),
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 50 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFF00B4AB), Color(0xFF02569B)],
                        ).createShader(bounds),
                        child: Text(
                          'Islam Mohamed',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isMobile ? 30 : 56,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        'Flutter Developer',
                        style: TextStyle(
                          fontSize: isMobile ? 16 : 22,
                          color: Colors.white70,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                _buildActionButtons(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1500),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(scale: value, child: child);
      },
      child: Wrap(
        spacing: 20,
        runSpacing: 20,
        alignment: WrapAlignment.center,
        children: [
          _buildGlowButton('View Projects', () => Navigator.pushNamed(context, '/projects')),
          _buildGlowButton('Contact Me', () => Navigator.pushNamed(context, '/contact'), isSecondary: true),
        ],
      ),
    );
  }

  Widget _buildGlowButton(String text, VoidCallback onPressed, {bool isSecondary = false}) {
    final baseColor = isSecondary ? const Color(0xFF00B4AB) : const Color(0xFF02569B);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedBuilder(
        animation: _glowController,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: baseColor.withOpacity(_glowController.value * 0.6),
                  blurRadius: 25,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: baseColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.isMobile(context) ? 25 : 40,
                  vertical: Responsive.isMobile(context) ? 15 : 20,
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                elevation: 10,
              ),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // 🔹 ABOUT SECTION
  Widget _buildAboutSection() {
    return Container(
      padding: EdgeInsets.all(Responsive.isMobile(context) ? 30 : 80),
      child: Column(
        children: [
          _buildSectionTitle('About Me'),
          const SizedBox(height: 40),
          GlassCard(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Text(
                "I'm a passionate Flutter developer who builds clean, scalable, and beautiful applications. "
                    "I enjoy crafting pixel-perfect UIs and integrating smart backend logic to create powerful digital experiences.",
                style: TextStyle(
                  fontSize: Responsive.isMobile(context) ? 16 : 20,
                  color: Colors.white.withOpacity(0.85),
                  height: 1.8,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 SKILLS SECTION
// Grouped Skills Data
  final skillGroups = [
    {
      'title': 'Core Flutter Skills',
      'skills': [
        {'name': 'Flutter', 'level': 0.97, 'color': const Color(0xFF02569B)},
        {'name': 'Dart', 'level': 0.93, 'color': const Color(0xFF00B4AB)},
        {'name': 'Firebase', 'level': 0.90, 'color': const Color(0xFFFFCA28)},
      ],
    },
    {
      'title': 'Advanced Development',
      'skills': [
        {'name': 'Clean Architecture', 'level': 0.92, 'color': const Color(0xFF4DB6AC)},
        {'name': 'State Management (Cubit/BLoC)', 'level': 0.91, 'color': const Color(0xFF64FFDA)},
        {'name': 'APIs & Backend Integration', 'level': 0.89, 'color': const Color(0xFF00B4AB)},
        {'name': 'UI/UX Design', 'level': 0.88, 'color': const Color(0xFF9C27B0)},
        {'name': 'Animations & Motion Design', 'level': 0.90, 'color': const Color(0xFF8E24AA)},
      ],
    },
    {
      'title': 'AI & Multimedia',
      'skills': [
        {'name': 'TensorFlow Lite', 'level': 0.75, 'color': const Color(0xFF42A5F5)},
        {'name': 'Audio Processing', 'level': 0.78, 'color': const Color(0xFFFF7043)},
      ],
    },
  ];

  Widget _buildSkillsSection() {
    return Container(
      padding: EdgeInsets.all(Responsive.isMobile(context) ? 30 : 80),
      child: Column(
        children: [
          _buildSectionTitle('Skills & Expertise'),
          const SizedBox(height: 60),

          // Loop through each skill group
          ...skillGroups.map((group) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFF00B4AB), Color(0xFF02569B)],
                    ).createShader(bounds),
                    child: Text(
                      group['title'] as String,
                      style: TextStyle(
                        fontSize: Responsive.isMobile(context) ? 28 : 36,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: (group['skills'] as List).length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: Responsive.isMobile(context)
                          ? 1
                          : Responsive.isTablet(context)
                          ? 2
                          : 3,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 1.5,
                    ),
                    itemBuilder: (context, index) {
                      final skill = (group['skills'] as List)[index];
                      return TweenAnimationBuilder(
                        duration: Duration(milliseconds: 600 + index * 150),
                        tween: Tween<double>(begin: 0, end: 1),
                        builder: (context, double value, child) {
                          return Transform.scale(
                            scale: value,
                            child: Opacity(opacity: value, child: child),
                          );
                        },
                        child: _buildSkillCard(
                          skill['name'] as String,
                          skill['level'] as double,
                          skill['color'] as Color,
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

// Existing skill card widget
  Widget _buildSkillCard(String name, double level, Color color) {
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 15),
            TweenAnimationBuilder(
              duration: const Duration(milliseconds: 1500),
              tween: Tween<double>(begin: 0, end: level),
              builder: (context, double value, child) {
                return Stack(
                  children: [
                    Container(
                      height: 10,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: value,
                      child: Container(
                        height: 10,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                            colors: [color, color.withOpacity(0.6)],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 10),
            Text(
              '${(level * 100).toInt()}%',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }


  // 🔹 REUSABLE SECTION TITLE
  Widget _buildSectionTitle(String text) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [Color(0xFF02569B), Color(0xFF00B4AB)],
      ).createShader(bounds),
      child: Text(
        text,
        style: TextStyle(
          fontSize: Responsive.isMobile(context) ? 36 : 48,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    );
  }

  // 🔹 PROJECTS PREVIEW
  Widget _buildProjectsPreview() {
    return Container(
      padding: EdgeInsets.all(Responsive.isMobile(context) ? 30 : 80),
      child: Column(
        children: [
          _buildSectionTitle('Featured Work'),
          const SizedBox(height: 60),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: Responsive.isMobile(context) ? 1 : Responsive.isTablet(context) ? 2 : 3,
              crossAxisSpacing: 30,
              mainAxisSpacing: 30,
              childAspectRatio: 0.85,
            ),
            itemCount: 3,
            itemBuilder: (context, index) {
              return TweenAnimationBuilder(
                duration: Duration(milliseconds: 800 + index * 200),
                tween: Tween<double>(begin: 0, end: 1),
                builder: (context, double value, child) {
                  return Transform.translate(offset: Offset(0, 50 * (1 - value)), child: Opacity(opacity: value, child: child));
                },
                child: _buildProjectPreviewCard(index),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProjectPreviewCard(int index) {
    // 🔹 Real project data with corrected Petro Bank description
    final List<Map<String,dynamic>> projects = [
      {
        'title': 'Enaya - عناية',
        'desc':
        'A health and appointment management app with elegant UI and real-time updates. Built with Flutter, Firebase, and Clean Architecture.',
        'image': 'assets/images/enaya.jpeg',
        'colors': [const Color(0xFF02569B), const Color(0xFF00B4AB)],
      },
      {
        'title': 'Mostakeem - مستقيم',
        'desc':
        'A full-featured Quran app to read, listen, and track prayer times. Built with Flutter, Firebase, and APIs.',
        'image': 'assets/images/mostakeem.jpeg',
        'colors': [const Color(0xFF00B4AB), const Color(0xFF64FFDA)],
      },
      {
        'title': 'Petro Bank',
        'desc':
        'A fuel station and car service app providing real-time station locations, navigation, and refueling management. Built with Flutter and Firebase.',
        'image': 'assets/images/petro_bank.jpeg',
        'colors': [const Color(0xFF141A35), const Color(0xFF02569B)],
      },
    ];

    bool _isHovered = false;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProjectDetailPage(project: projects[index]),
            ),
          );
        },
        child: AnimatedScale(
          scale: _isHovered ? 1.03 : 1.0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          child: GlassCard(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // 🔹 Background image
                  Image.asset(
                    projects[index]['image'],
                    fit: BoxFit.cover,
                  ),

                  // 🔹 Gradient overlay for text contrast
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.15),
                          Colors.black.withOpacity(0.75),
                        ],
                      ),
                    ),
                  ),

                  // 🔹 Soft color glow (top-right)
                  Positioned(
                    top: -60,
                    right: -60,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            (projects[index]['colors'] as List<Color>)[1].withOpacity(0.5),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                  // 🔹 Project content
                  Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Icon container
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.flutter_dash,
                              color: Colors.white, size: 30),
                        ),

                        const Spacer(),

                        // Title
                        Text(
                          projects[index]['title']!,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.3,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Description
                        Text(
                          projects[index]['desc']!,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
