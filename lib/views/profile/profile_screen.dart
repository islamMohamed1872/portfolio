import 'package:flutter/material.dart';
import '../../services/responsive_helper.dart';
import '../widgets/animated_background.dart';
import '../widgets/glass_card.dart';
import '../widgets/navbar.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _pulseController;
  int _navIndex = 1;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000))
      ..forward();
    _pulseController = AnimationController(
        vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ParticlesBackground(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding:
                EdgeInsets.all(Responsive.isMobile(context) ? 20 : 60),
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    _buildProfileHeader(),
                    const SizedBox(height: 40),
                    _buildInfoCards(),
                    const SizedBox(height: 40),
                    _buildExperience(),
                    const SizedBox(height: 100),
                  ],
                ),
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

  // 🔹 HEADER
  Widget _buildProfileHeader() {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1200),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Opacity(
          opacity: value,
          child: Transform.scale(scale: 0.8 + (value * 0.2), child: child),
        );
      },
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color:
                      const Color(0xFF00B4AB).withOpacity(_pulseController.value * 0.4),
                      blurRadius: 40 + _pulseController.value * 20,
                      spreadRadius: 10 + _pulseController.value * 10,
                    ),
                  ],
                ),
                child: child,
              );
            },
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFF02569B), Color(0xFF00B4AB)],
                ),
                border: Border.all(color: Colors.white.withOpacity(0.3), width: 3),
              ),
              child: ClipOval(
                child: Image.asset(
                  "assets/images/my_image.jpeg",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.white, Color(0xFF64FFDA)],
            ).createShader(bounds),
            child: Text(
              'Islam Mohamed',
              style: TextStyle(
                fontSize: Responsive.isMobile(context) ? 36 : 48,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Flutter Developer',
            style: TextStyle(
              fontSize: Responsive.isMobile(context) ? 16 : 20,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 PERSONAL INFO
  Widget _buildInfoCards() {
    final info = [
      {
        'icon': Icons.email,
        'title': 'Email',
        'value': 'islam.mohamed1872@gmail.com'
      },
      {
        'icon': Icons.location_on,
        'title': 'Location',
        'value': 'Cairo, Egypt'
      },
      {
        'icon': Icons.work,
        'title': 'Experience',
        'value': '2+ Years'
      },
      {
        'icon': Icons.school,
        'title': 'Education',
        'value': 'B.Sc. in Computer & Info. Science, Ain Shams University'
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: Responsive.isMobile(context) ? 1 : 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 2.8,
      ),
      itemCount: info.length,
      itemBuilder: (context, index) {
        return TweenAnimationBuilder(
          duration: Duration(milliseconds: 600 + index * 150),
          tween: Tween<double>(begin: 0, end: 1),
          builder: (context, double value, child) {
            return Transform.translate(
              offset: Offset(100 * (1 - value), 0),
              child: Opacity(opacity: value, child: child),
            );
          },
          child: GlassCard(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF02569B), Color(0xFF00B4AB)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(info[index]['icon'] as IconData,
                        color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(info[index]['title'] as String,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 5),
                        Text(
                          info[index]['value'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // 🔹 EXPERIENCE SECTION
  Widget _buildExperience() {
    final experience = [
      {
        'role': 'Flutter Developer',
        'company': 'Support Source',
        'description':
        'Built multiple production-grade apps using Flutter, Firebase, APIs, and clean architecture, including e-commerce, hotel management, and Islamic apps.'
      },
      {
        'role': 'Instructor & Mentor',
        'company': 'Ischool & Timedoor Academy',
        'description':
        'Taught over 250 students aged 4–18 programming concepts and Flutter development. Led Flutter committee and summer training programs.'
      },
      {
        'role': 'Software Developer Intern',
        'company': 'Ain Shams University Projects',
        'description':
        'Worked on academic and IoT-based systems focusing on UI/UX and data integration using Firebase and APIs.'
      },
    ];

    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF00B4AB), Color(0xFF64FFDA)],
          ).createShader(bounds),
          child: Text(
            'Experience',
            style: TextStyle(
              fontSize: Responsive.isMobile(context) ? 32 : 40,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 30),
        ...List.generate(experience.length, (index) {
          return TweenAnimationBuilder(
            duration: Duration(milliseconds: 800 + index * 200),
            tween: Tween<double>(begin: 0, end: 1),
            builder: (context, double value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 50 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              child: GlassCard(
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF02569B), Color(0xFF00B4AB)],
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child:
                            const Icon(Icons.work_outline, color: Colors.white),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  experience[index]['role'] as String,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  experience[index]['company'] as String,
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Text(
                        experience[index]['description'] as String,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
