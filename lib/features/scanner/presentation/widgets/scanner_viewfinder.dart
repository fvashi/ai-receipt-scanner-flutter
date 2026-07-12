import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

class ScannerViewfinder extends StatefulWidget {
  const ScannerViewfinder({super.key, required this.imageFile});

  final File? imageFile;

  @override
  State<ScannerViewfinder> createState() => _ScannerViewfinderState();
}

class _ScannerViewfinderState extends State<ScannerViewfinder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.sheet),
      child: ColoredBox(
        color: Colors.black.withValues(alpha: 0.85),
        child: widget.imageFile == null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, _) => CustomPaint(
                      painter: _CornerBracketsPainter(
                        opacity: 0.4 + _pulseController.value * 0.6,
                      ),
                    ),
                  ),
                  Center(
                    child: Text(
                      'Position receipt here',
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ],
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(widget.imageFile!, fit: BoxFit.cover, cacheWidth: 800),
                  Center(
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey(widget.imageFile!.path),
                      tween: Tween(begin: 0, end: 1),
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.elasticOut,
                      builder: (context, value, child) =>
                          Transform.scale(scale: value, child: child),
                      child: const _SuccessCheckmark(),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _SuccessCheckmark extends StatelessWidget {
  const _SuccessCheckmark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: const BoxDecoration(
        color: AppColors.success,
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.check_rounded, color: Colors.white, size: 32),
    );
  }
}

class _CornerBracketsPainter extends CustomPainter {
  _CornerBracketsPainter({required this.opacity});

  final double opacity;

  static const double _length = 24;
  static const double _inset = 16;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: opacity)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    void bracket(Offset corner, Offset toX, Offset toY) {
      canvas.drawLine(corner, corner + toX, paint);
      canvas.drawLine(corner, corner + toY, paint);
    }

    bracket(
      const Offset(_inset, _inset),
      const Offset(_length, 0),
      const Offset(0, _length),
    );
    bracket(
      Offset(size.width - _inset, _inset),
      const Offset(-_length, 0),
      const Offset(0, _length),
    );
    bracket(
      Offset(_inset, size.height - _inset),
      const Offset(_length, 0),
      const Offset(0, -_length),
    );
    bracket(
      Offset(size.width - _inset, size.height - _inset),
      const Offset(-_length, 0),
      const Offset(0, -_length),
    );
  }

  @override
  bool shouldRepaint(_CornerBracketsPainter oldDelegate) =>
      oldDelegate.opacity != opacity;
}
