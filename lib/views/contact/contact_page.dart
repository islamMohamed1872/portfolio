import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../services/responsive_helper.dart';
import '../widgets/animated_background.dart';
import '../widgets/glass_card.dart';
import '../widgets/navbar.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({Key? key}) : super(key: key);

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _pulseController;
  int _navIndex = 3;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..forward();
    _pulseController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> sendEmail() async {
    const serviceId = 'service_6paynqv';
    const templateId = 'template_umn4yui';
    const userId = 'EQqxCPxbOc2onrmqO';

    final url = Uri.parse('https://api.emailjs.com/api/v1.0/email/send');
    final response = await http.post(
      url,
      headers: {
        'origin': 'http://localhost',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'service_id': serviceId,
        'template_id': templateId,
        'user_id': userId,
        'template_params': {
          'from_name': _nameController.text,
          'from_email': _emailController.text,
          'message': _messageController.text,
        }
      }),
    );

    if (response.statusCode == 200) {
      print('✅ Email sent successfully!');
    } else {
      print('❌ Failed to send: ${response.body}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    return Scaffold(
      body: ParticlesBackground(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 20 : isTablet ? 60 : 120,
                vertical: 60,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 60),
                      _buildHeader(context),
                      const SizedBox(height: 60),
                      _buildResponsiveLayout(isMobile, isTablet),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),

            // 🔹 Animated Bottom Navigation Bar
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

  Widget _buildHeader(BuildContext context) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1000),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(offset: Offset(0, 30 * (1 - value)), child: child),
        );
      },
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Color(0xFF00B4AB), Color(0xFF02569B)],
        ).createShader(bounds),
        child: Text(
          'Get in Touch',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: Responsive.isMobile(context)
                ? 36
                : Responsive.isTablet(context)
                ? 48
                : 56,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildResponsiveLayout(bool isMobile, bool isTablet) {
    if (isMobile) {
      return Column(
        children: [
          _buildContactInfo(isMobile: true),
          const SizedBox(height: 40),
          _buildContactForm(),
        ],
      );
    } else {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 4, child: _buildContactInfo()),
          SizedBox(width: isTablet ? 40 : 80),
          Expanded(flex: 5, child: _buildContactForm()),
        ],
      );
    }
  }

  Widget _buildContactInfo({bool isMobile = false}) {
    final info = [
      {'icon': Icons.email, 'label': 'Email', 'value': 'islam.mohamed1872@gmail.com'},
      {'icon': Icons.phone, 'label': 'Phone', 'value': '+20 155 427 0294'},
      {'icon': Icons.location_on, 'label': 'Location', 'value': 'Cairo, Egypt'},
    ];

    return Wrap(
      alignment: WrapAlignment.center,
      runSpacing: 20,
      spacing: 20,
      children: info.map((item) {
        return SizedBox(
          width: isMobile ? double.infinity : 250,
          child: GlassCard(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF00B4AB), Color(0xFF02569B)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF00B4AB)
                                  .withOpacity(_pulseController.value * 0.6),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(item['icon'] as IconData, color: Colors.white, size: 26),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  Text(item['label'] as String,
                      style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  Text(
                    item['value'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildContactForm() {
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                "Send a Message",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 30),
              _buildTextField(_nameController, "Your Name", Icons.person),
              const SizedBox(height: 20),
              _buildTextField(_emailController, "Your Email", Icons.email),
              const SizedBox(height: 20),
              _buildTextField(_messageController, "Your Message", Icons.message, maxLines: 5),
              const SizedBox(height: 30),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, IconData icon,
      {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF00B4AB)),
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFF00B4AB)),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'This field cannot be empty';
        }
        return null;
      },
    );
  }

  Widget _buildSubmitButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: ElevatedButton.icon(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            sendEmail();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('✅ Message sent successfully!')),
            );
            _nameController.clear();
            _emailController.clear();
            _messageController.clear();
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00B4AB),
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          elevation: 10,
        ),
        icon: const Icon(Icons.send_rounded, color: Colors.white),
        label: const Text(
          'Send Message',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}
