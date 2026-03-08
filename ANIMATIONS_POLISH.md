# UI Polish & Animations Guide

This document provides implementation guidance for adding smooth animations and polish to the Spiritual Insights app.

## 1. Screen Transition Animations

### Page Route Animations
Use custom page transition builders for spiritual theme:

```dart
class FadePageTransition extends PageTransition {
  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(opacity: animation, child: child);
  }
}

class ScalePageTransition extends PageTransition {
  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return ScaleTransition(scale: animation, child: child);
  }
}
```

## 2. Widget Animations

### Card Hover Effects
Enable scale and shadow animations on card tap:

```dart
GestureDetector(
  onTapDown: (_) {
    setState(() => isPressed = true);
  },
  onTapUp: (_) {
    setState(() => isPressed = false);
  },
  child: Transform.scale(
    scale: isPressed ? 0.95 : 1.0,
    child: Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: isPressed ? 4 : 12,
            color: color.withValues(alpha: isPressed ? 0.2 : 0.3),
          ),
        ],
      ),
    ),
  ),
)
```

### Button Animations
Animated button with ripple and scale:

```dart
class AnimatedButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  
  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _controller.forward().then((_) {
          _controller.reverse();
        });
        widget.onPressed();
      },
      child: ScaleTransition(
        scale: Tween<double>(begin: 1, end: 0.95).animate(_controller),
        child: ElevatedButton(
          onPressed: () {},
          child: Text(widget.label),
        ),
      ),
    );
  }
}
```

## 3. Loading & Progress Animations

### Custom Progress Indicator
Spiritual circular progress:

```dart
class SpiritualProgressIndicator extends StatefulWidget {
  final double progress; // 0.0 to 1.0

  const SpiritualProgressIndicator({required this.progress});

  @override
  State<SpiritualProgressIndicator> createState() =>
      _SpiritualProgressIndicatorState();
}

class _SpiritualProgressIndicatorState
    extends State<SpiritualProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: SizedBox(
        width: 50,
        height: 50,
        child: CircularProgressIndicator(
          value: widget.progress,
          strokeWidth: 4,
          valueColor: AlwaysStoppedAnimation<Color>(
            Color.lerp(
              const Color(0xFFFFE66D),
              const Color(0xFFFF6B6B),
              widget.progress,
            )!,
          ),
          backgroundColor: const Color(0xFFFFC9A3),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

## 4. Text Animations

### Fade-in Text
Animated text entrance:

```dart
class FadeInText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final Duration delay;

  const FadeInText(
    this.text, {
    this.style,
    this.delay = const Duration(milliseconds: 800),
  });

  @override
  State<FadeInText> createState() => _FadeInTextState();
}

class _FadeInTextState extends State<FadeInText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Text(widget.text, style: widget.style),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

## 5. Celebration Animation

### Completion Celebration with Particles
After coloring completion:

```dart
class CelebrationAnimation extends StatefulWidget {
  @override
  State<CelebrationAnimation> createState() => _CelebrationAnimationState();
}

class _CelebrationAnimationState extends State<CelebrationAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..forward();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: CelebrationPainter(_controller.value),
      size: Size.infinite,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class CelebrationPainter extends CustomPainter {
  final double progress;

  CelebrationPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.amber.withValues(alpha: 1 - progress)
      ..strokeWidth = 2;

    for (int i = 0; i < 10; i++) {
      final angle = (i / 10) * 2 * 3.14159;
      final distance = 100 + progress * 100;
      final x = size.width / 2 +
          cos(angle + progress * 2 * 3.14159) * distance;
      final y = size.height / 2 +
          sin(angle + progress * 2 * 3.14159) * distance;

      canvas.drawCircle(Offset(x, y), 4, paint);
    }
  }

  @override
  bool shouldRepaint(CelebrationPainter oldDelegate) => true;
}
```

## 6. Shimmer Loading Effect

### Shimmer for skeleton screens:

```dart
class ShimmerLoading extends StatefulWidget {
  final Widget child;

  const ShimmerLoading({required this.child});

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) {
        return LinearGradient(
          begin: Alignment(-1.0, -1.0),
          end: Alignment(1.0, 1.0),
          transform: _SlidingGradientTransform(_controller.value),
          colors: const [
            Colors.grey,
            Colors.white70,
            Colors.grey,
          ],
        ).createShader(bounds);
      },
      child: widget.child,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class _SlidingGradientTransform extends GradientTransform {
  final double progress;

  _SlidingGradientTransform(this.progress);

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * progress * 2, 0, 0);
  }
}
```

## 7. Swipe Animations

### Card Swipe for audio player:

```dart
class SwipeableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onSwipeLeft;
  final VoidCallback onSwipeRight;

  const SwipeableCard({
    required this.child,
    required this.onSwipeLeft,
    required this.onSwipeRight,
  });

  @override
  State<SwipeableCard> createState() => _SwipeableCardState();
}

class _SwipeableCardState extends State<SwipeableCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset _offset = Offset.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        setState(() {
          _offset += details.delta;
        });
      },
      onHorizontalDragEnd: (details) {
        if (_offset.dx > 100) {
          widget.onSwipeRight();
        } else if (_offset.dx < -100) {
          widget.onSwipeLeft();
        }
        _controller.forward();
        setState(() => _offset = Offset.zero);
      },
      child: Transform.translate(
        offset: _offset,
        child: Opacity(
          opacity: 1 - (_offset.dx.abs() / 200),
          child: widget.child,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

## 8. Implementation Checklist

- [ ] Add page transition animations to all routes
- [ ] Implement card scale animations in Kids Zone
- [ ] Add button animations to all action buttons
- [ ] Create loading indicator for audio playback
- [ ] Add fade-in for text elements
- [ ] Implement celebration animation for coloring completion
- [ ] Add shimmer effect for skeleton screens
- [ ] Implement swipe gestures for audio player
- [ ] Test all animations on low-end devices
- [ ] Optimize animation performance

---

## Performance Tips

1. **Use `shouldRasterize`** for complex animations
2. **Limit animations** in list views
3. **Use `AnimationController.forward()`** carefully
4. **Prefer `Transform`** over position changes
5. **Profile with Flutter DevTools** to check jank

---

## Resources

- Flutter Animation Docs: https://flutter.dev/docs/development/ui/animations
- Rive for advanced animations: https://rive.app
- Lottie for JSON animations: https://pub.dev/packages/lottie

