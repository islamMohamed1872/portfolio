// 3D Tilt Card Effect
import 'package:flutter/material.dart';

class TiltCard extends StatefulWidget {
  final Widget child;
  const TiltCard({Key? key, required this.child}) : super(key: key);

  @override
  State<TiltCard> createState() => _TiltCardState();
}

class _TiltCardState extends State<TiltCard> {
  double _rotateX = 0.0;
  double _rotateY = 0.0;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (event) {
        final box = context.findRenderObject() as RenderBox?;
        if (box != null) {
          final localPosition = box.globalToLocal(event.position);
          final width = box.size.width;
          final height = box.size.height;

          setState(() {
            _rotateY = ((localPosition.dx / width) - 0.5) * 0.3;
            _rotateX = ((localPosition.dy / height) - 0.5) * -0.3;
          });
        }
      },
      onExit: (_) {
        setState(() {
          _rotateX = 0.0;
          _rotateY = 0.0;
        });
      },
      child: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 200),
        tween: Tween<double>(begin: 0, end: 1),
        builder: (context, double value, child) {
          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateX(_rotateX * value)
              ..rotateY(_rotateY * value),
            alignment: Alignment.center,
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}