import 'package:flutter/material.dart';
import 'package:portfolio/views/projects/project_details_page.dart';
import '../../services/responsive_helper.dart';
import '../widgets/animated_background.dart';
import '../widgets/glass_card.dart';
import '../widgets/navbar.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({Key? key}) : super(key: key);

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _navIndex = 2;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final projects = [
      {
        'title': 'Enaya - عناية',
        'desc':
        'A health and beauty services app that allows users to explore, book, and manage appointments with clinics and professionals. Built with Flutter, Firebase, APIs, and Clean Architecture.',
        'image': 'assets/images/enaya.jpeg',
        'color': const Color(0xFFFF6B9D),
        'googlePlay': 'https://play.google.com/store/apps/details?id=com.afaqalspl.hakema',
        'appStore': null, // Not yet published
        'liveDemo': null,
        'sourceCode': null,
      },
      {
        'title': 'Mostakeetm - مستقيم',
        'desc':
        'Read & listen to the Holy Quran, track prayer times, and mark reading progress. Built with Flutter, Clean Architecture, Firebase, and APIs.',
        'image': 'assets/images/mostakeem.jpeg',
        'color': const Color(0xFF00B4AB),
        'googlePlay': 'https://play.google.com/store/apps/details?id=com.afaqalspl.moshaf',
        'appStore': 'https://apps.apple.com/eg/app/mostakeem-%D9%85%D8%B3%D8%AA%D9%82%D9%8A%D9%85/id6754695857',
        'liveDemo': 'https://www.youtube.com/watch?v=C9CXcm7krk8',
        'sourceCode': null,
      },
      {
        'title': 'Perto Bank',
        'desc':
        'A modern banking interface concept built with Flutter, featuring clean UI, transaction history, and account insights. Focused on performance and responsive design.',
        'image': 'assets/images/petro_bank.jpeg',
        'color': const Color(0xFF141A35),
        'googlePlay': null,
        'appStore': null,
        'liveDemo': null,
        'sourceCode': null,
      },
      {
        'title': 'Spana - Home Services',
        'desc':
        'A full home services app using Flutter, Firebase Authentication, Firestore, Realtime DB, and Clean Architecture.',
        'image': 'assets/images/spana.jpeg',
        'color': const Color(0xFF02569B),
        'googlePlay': null,
        'appStore': null,
        'liveDemo': null,
        'sourceCode': null,
      },
      {
        'title': 'Arabic Journey',
        'desc':
        'Interactive app that teaches Arabic letters and vowels using audio, animations, and Firebase backend. Built with Flutter & Cubit.',
        'image': 'assets/images/arabic_journey.jpeg',
        'color': const Color(0xFF64FFDA),
        'googlePlay': null,
        'appStore': null,
        'liveDemo': null,
        'sourceCode': null,
      },
      {
        'title': 'Coffee Shop System',
        'desc':
        'E-commerce style coffee app with admin panel for products and user moderation using Flutter & Firebase.',
        'image': 'assets/images/coffee_app.jpeg',
        'color': const Color(0xFFFFA07A),
        'googlePlay': null,
        'appStore': null,
        'liveDemo': null,
        'sourceCode': null,
      },
      {
        'title': 'Cairo City Center Hotel',
        'desc':
        'Desktop hotel management app for handling reservations, finance, and accounting. Built with Flutter & Firebase.',
        'image': 'assets/images/hotel_app.jpeg',
        'color': const Color(0xFF8E0303),
        'googlePlay': null,
        'appStore': null,
        'liveDemo': null,
        'sourceCode': null,
      },
      {
        'title': 'Employee Scheduling System',
        'desc':
        'Desktop app managing employees, tasks, and departments using Flutter, APIs, and Clean Architecture.',
        'image': 'assets/images/schedule_app.jpeg',
        'color': const Color(0xFF4CAF50),
        'googlePlay': null,
        'appStore': null,
        'liveDemo': null,
        'sourceCode': null,
      },
    ];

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
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Color(0xFF00B4AB), Color(0xFF02569B)],
                      ).createShader(bounds),
                      child: Text(
                        'My Projects',
                        style: TextStyle(
                          fontSize:
                          Responsive.isMobile(context) ? 40 : 56,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: Responsive.isMobile(context)
                            ? 1
                            : Responsive.isTablet(context)
                            ? 2
                            : 3,
                        crossAxisSpacing: 25,
                        mainAxisSpacing: 25,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: projects.length,
                      itemBuilder: (context, index) {
                        return TweenAnimationBuilder(
                          duration:
                          Duration(milliseconds: 500 + index * 100),
                          tween: Tween<double>(begin: 0, end: 1),
                          builder:
                              (context, double value, child) {
                            return Transform.scale(
                              scale: 0.8 + (value * 0.2),
                              child: Opacity(
                                  opacity: value, child: child),
                            );
                          },
                          child:
                          _buildProjectCard(projects[index], index),
                        );
                      },
                    ),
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

  Widget _buildProjectCard(Map<String, dynamic> project, int index) {
    final color = project['color'] as Color;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProjectDetailPage(project: project),
            ),
          );
        },
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(_controller.value * 0.4),
                    blurRadius: 20 + _controller.value * 10,
                    spreadRadius: _controller.value * 3,
                  ),
                ],
              ),
              child: child,
            );
          },
          child: GlassCard(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // 🔹 Background project image with overlay
                  Image.asset(
                    project['image'] as String,
                    fit: BoxFit.cover,
                    color: Colors.black.withOpacity(0.4),
                    colorBlendMode: BlendMode.darken,
                  ),
                  // 🔹 Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color.withOpacity(0.7), Colors.black54],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  // 🔹 Project info content
                  Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.flutter_dash,
                              size: 34, color: color),
                        ),
                        const Spacer(),
                        Text(
                          project['title'] as String,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          project['desc'] as String,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.85),
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: color, width: 1),
                              ),
                              child: const Text(
                                'View Details',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Icon(Icons.arrow_forward,
                                color: color, size: 20),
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
      ),
    );
  }
}
