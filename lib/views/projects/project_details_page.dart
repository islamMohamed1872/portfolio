import 'package:flutter/material.dart';
import 'package:portfolio/views/projects/widgets/YoutubePlayerWidget.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../services/responsive_helper.dart';
import '../widgets/animated_background.dart';

class ProjectDetailPage extends StatefulWidget {
  final Map<String, dynamic> project; // ✅ Receive full project data
  const ProjectDetailPage({Key? key, required this.project}) : super(key: key);

  @override
  State<ProjectDetailPage> createState() => _ProjectDetailPageState();
}

class _ProjectDetailPageState extends State<ProjectDetailPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))
      ..forward();
    _glowController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _glowController.dispose();
    super.dispose();
  }
  Widget _buildLinkButtons(Map<String, dynamic> project) {
    final googlePlay = project['googlePlay'];
    final appStore = project['appStore'];
    final liveDemo = project['liveDemo'];
    final sourceCode = project['sourceCode'];

    final buttons = <Widget>[];

    if (googlePlay != null) {
      buttons.add(_buildLinkButton(
        Icons.android,
        'Google Play',
        googlePlay,
        const Color(0xFF3DDC84), // 🟢 Google Play green
      ));
    }
    if (appStore != null) {
      buttons.add(_buildLinkButton(
        Icons.apple,
        'App Store',
        appStore,
        const Color(0xFF0D96F6), // 🔵 App Store blue
      ));
    }
    if (liveDemo != null) {
      buttons.add(_buildLinkButton(
        Icons.play_circle_fill_rounded,
        'Live Demo',
        liveDemo,
        const Color(0xFFFF3B30),
        isLiveDemo: true, // 👈 new flag
      ));
    }
    if (sourceCode != null) {
      buttons.add(_buildLinkButton(
        Icons.code_rounded,
        'Source Code',
        sourceCode,
        const Color(0xFF6C63FF), // 🟣 Bright purple for visibility
      ));
    }

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.start,
      children: buttons,
    );
  }

  Widget _buildLinkButton(
      IconData icon, String label, String url, Color color, {bool isLiveDemo = false}) {
    return InkWell(
      onTap: () async {
        if (isLiveDemo) {
          _showLiveDemoPopup(url); // 👈 show video popup
        } else if (await canLaunchUrl(Uri.parse(url))) {
          await launchUrl(Uri.parse(url),
              mode: LaunchMode.externalApplication);
        }
      },
      borderRadius: BorderRadius.circular(12),
      hoverColor: color.withOpacity(0.1),
      splashColor: color.withOpacity(0.2),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }


  void _showLiveDemoPopup(String url) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.black.withOpacity(0.9),
          insetPadding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: YoutubePlayerWidget(url: url),
          ),
        );
      },
    ).then((_) {
      // Stop the video after closing
      FocusScope.of(context).unfocus();
    });
  }






  @override
  Widget build(BuildContext context) {
    final project = widget.project; // ✅ Easier access
    return Scaffold(
      body: ParticlesBackground(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              Padding(
                padding: EdgeInsets.all(Responsive.isMobile(context) ? 20 : 60),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProjectImage(project['image']),
                    const SizedBox(height: 40),
                    _buildDescription(project['title'], project['desc']),
                    const SizedBox(height: 40),
                    _buildTechnologies(),
                    const SizedBox(height: 40),
                    _buildFeatures(project['title']),
                    const SizedBox(height: 50),
                    _buildLinkButtons(widget.project),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            const Spacer(),
            const Text(
              'Project Details',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 20,
                letterSpacing: 1,
              ),
            ),
            const Spacer(),
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectImage(String imagePath) {
    return AnimatedBuilder(
      animation: _glowController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00B4AB).withOpacity(_glowController.value * 0.4),
                blurRadius: 30 + _glowController.value * 15,
                spreadRadius: 5,
              ),
            ],
          ),
          child: child,
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Image.asset(
          imagePath,
          height: Responsive.isMobile(context) ? 220 : 400,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildDescription(String title, String desc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF00B4AB), Color(0xFF02569B)],
          ).createShader(bounds),
          child: Text(
            title,
            style: TextStyle(
              fontSize: Responsive.isMobile(context) ? 32 : 44,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 15),
        Text(
          desc,
          style: TextStyle(
            fontSize: Responsive.isMobile(context) ? 16 : 18,
            color: Colors.white.withOpacity(0.9),
            height: 1.8,
          ),
        ),
      ],
    );
  }

  Widget _buildTechnologies() {
    final techs = [
      'Flutter',
      'Firebase',
      'REST API',
      'Clean Architecture',
      'State Mgmt'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Technologies',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: techs.map((tech) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF02569B), Color(0xFF00B4AB)],
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00B4AB).withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Text(
                tech,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildFeatures(String title) {
    // Optional: different features per project if desired later
    final defaultFeatures = [
      'Smooth animations & clean UI',
      'Firebase integration',
      'Offline mode support',
      'Responsive design',
      'Real-time synchronization',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Key Features',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        const SizedBox(height: 20),
        ...defaultFeatures.map((feature) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Color(0xFF00B4AB), size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    feature,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Center(
      child: Wrap(
        spacing: 20,
        runSpacing: 15,
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00B4AB),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              elevation: 10,
            ),
            icon: const Icon(Icons.play_circle_fill_rounded, color: Colors.white),
            label: const Text(
              'View Live Demo',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white.withOpacity(0.08),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              elevation: 5,
            ),
            icon: const Icon(Icons.code_rounded, color: Colors.white),
            label: const Text(
              'View Source Code',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
