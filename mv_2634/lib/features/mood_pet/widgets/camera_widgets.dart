import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/theme/theme.dart';
import 'camera_tokens.dart';

class CameraPetFrame extends StatelessWidget {
  final bool frontCamera;
  final Widget? child;
  const CameraPetFrame({super.key, required this.frontCamera, this.child});

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(20);
    return AspectRatio(
      aspectRatio: 3 / 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          border: Border.all(color: CameraTokens.white15, width: 2),
        ),
        child: ClipRRect(
          borderRadius: borderRadius.subtract(
            const BorderRadius.all(Radius.circular(2)),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              child ??
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: frontCamera
                            ? const [
                                CameraTokens.previewGrad2,
                                CameraTokens.previewGrad1,
                              ]
                            : const [
                                CameraTokens.previewGrad1,
                                CameraTokens.previewGrad2,
                              ],
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class CameraPetShutterButton extends StatefulWidget {
  final VoidCallback onTap;
  const CameraPetShutterButton({super.key, required this.onTap});

  @override
  State<CameraPetShutterButton> createState() => _CameraPetShutterButtonState();
}

class _CameraPetShutterButtonState extends State<CameraPetShutterButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final paddingLeft = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 32.0,
    );
    final outerSize = getValueForScreenType(
      context: context,
      mobile: 84.0,
      tablet: 104.0,
    );
    final innerSize = getValueForScreenType(
      context: context,
      mobile: 60.0,
      tablet: 74.0,
    );
    return Padding(
      padding: EdgeInsets.only(left: paddingLeft),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.94 : 1.0,
          duration: const Duration(milliseconds: 120),
          child: Container(
            width: outerSize,
            height: outerSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CameraTokens.shutterWhite,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Center(
              child: Container(
                width: innerSize,
                height: innerSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: CameraTokens.focusYellow,
                ),
                child: CustomPaint(painter: _CameraPawIconPainter()),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CameraPawIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1B1B1B)
      ..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2 + 2);
    final pad = size.width * 0.09;
    canvas.drawCircle(center, size.width * 0.18, paint);
    canvas.drawCircle(
      Offset(center.dx - pad * 1.2, center.dy - size.height * 0.22),
      pad,
      paint,
    );
    canvas.drawCircle(
      Offset(center.dx + pad * 1.2, center.dy - size.height * 0.22),
      pad,
      paint,
    );
    canvas.drawCircle(
      Offset(center.dx - size.width * 0.18, center.dy - size.height * 0.08),
      pad,
      paint,
    );
    canvas.drawCircle(
      Offset(center.dx + size.width * 0.18, center.dy - size.height * 0.08),
      pad,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CameraFlipMiniButton extends StatelessWidget {
  final VoidCallback onTap;
  const CameraFlipMiniButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return _CameraMiniActionButton(
      onTap: onTap,
      icon: Icons.flip_camera_ios_rounded,
    );
  }
}

class CameraGalleryMiniButton extends StatelessWidget {
  final VoidCallback onTap;
  const CameraGalleryMiniButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0),
      child: _CameraMiniActionButton(onTap: onTap, icon: Icons.image_outlined),
    );
  }
}

class _CameraMiniActionButton extends StatelessWidget {
  final VoidCallback onTap;
  final IconData icon;
  const _CameraMiniActionButton({required this.onTap, required this.icon});

  @override
  Widget build(BuildContext context) {
    final size = getValueForScreenType(
      context: context,
      mobile: 60.0,
      tablet: 80.0,
    );
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 30.0,
      tablet: 40.0,
    );
    final radius = getValueForScreenType(
      context: context,
      mobile: 26.0,
      tablet: 30.0,
    );
    final blurRadius = getValueForScreenType(
      context: context,
      mobile: 10.0,
      tablet: 14.0,
    );
    return Material(
      color: Colors.transparent,
      child: InkResponse(
        onTap: onTap,
        radius: radius,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.primaryColor,
                AppTheme.primaryColor.withOpacity(0.25),
              ],
            ),
            border: Border.all(color: CameraTokens.white15),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryColor.withOpacity(0.25),
                blurRadius: blurRadius,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: iconSize),
        ),
      ),
    );
  }
}
