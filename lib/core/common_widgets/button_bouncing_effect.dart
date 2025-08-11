import 'package:flutter/material.dart';

class ButtonBouncingEffect extends StatefulWidget {
  const ButtonBouncingEffect({
    super.key,
    required this.child,
    this.onTap,
    this.fromSettingScreen = false,
    this.withSoundEffect = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final bool fromSettingScreen;
  final bool withSoundEffect;

  @override
  State<ButtonBouncingEffect> createState() => _ButtonBouncingEffectState();
}

class _ButtonBouncingEffectState extends State<ButtonBouncingEffect> {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() => _scale = 0.95);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _scale = 1.0);
  }

  void _onTapCancel() {
    setState(() => _scale = 1.0);
  }

  void _onDoubleTap() {
    setState(() => _scale = 1.0);
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: _onDoubleTap,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 150),
        child: Material(
          color: Colors.transparent, // Keep ripple visible over background
          child: InkWell(
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            onTap: widget.onTap,
            onTapDown: _onTapDown,
            onTapUp: _onTapUp,
            onTapCancel: _onTapCancel,

            borderRadius: BorderRadius.circular(100), // If circular
            child: widget.child,
          ),
        ),
      ),
    );
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.95),
      onTapUp: (_) async {
        setState(() => _scale = 1.0);

        widget.onTap?.call();
      },
      onDoubleTap: () async {
        setState(() => _scale = 1.0);
        widget.onTap?.call();
      },
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 150),
        child: widget.child,
      ),
    );
  }
}

Future giveHapticFeedback({bool twoTimes = false}) async {
  return;
}
