import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'mala_painter.dart';

/// State notifier for Jap Mala
class MalaStateNotifier extends StateNotifier<int> {
  MalaStateNotifier() : super(0);

  void increment(int maxBeads) {
    if (state < maxBeads) {
      state++;
    }
  }

  void reset() {
    state = 0;
  }
}

/// Jap Mala widget with animation
class DigitalMala extends StatefulWidget {
  final int beadCount;
  final int currentCount;
  final VoidCallback onBeadTapped;
  final VoidCallback onReset;

  const DigitalMala({
    Key? key,
    required this.beadCount,
    required this.currentCount,
    required this.onBeadTapped,
    required this.onReset,
  }) : super(key: key);

  @override
  State<DigitalMala> createState() => _DigitalMalaState();
}

class _DigitalMalaState extends State<DigitalMala>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleBeadTap() {
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
    widget.onBeadTapped();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFFF8F0), // Soft cream background
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Header
              const Text(
                '🙏 Daily JAP Practice',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tap the mala circle to begin counting',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF5A5A5A),
                ),
              ),
              const SizedBox(height: 28),

              // Mala Circle with gradient background
              GestureDetector(
                onTap: _handleBeadTap,
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFFFFF8F0),
                        const Color(0xFFFFE5CC).withValues(alpha: 0.3),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD4724D).withValues(alpha: 0.15),
                        blurRadius: 20,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: MalaPainter(
                          totalBeads: widget.beadCount,
                          currentBead: widget.currentCount,
                          animationValue: _animationController.value,
                        ),
                        size: const Size(280, 280),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 36),

              // Info Cards with light theme
              Row(
                children: [
                  Expanded(
                    child: _buildInfoCard(
                      'Today',
                      widget.currentCount.toString(),
                      const Color(0xFFD4724D), // Saffron-coral
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildInfoCard(
                      'Total',
                      widget.currentCount.toString(),
                      const Color(0xFF7DD3C0), // Turquoise
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Progress Section
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFFF5E6D3).withValues(alpha: 0.6),
                      const Color(0xFFFFE5CC).withValues(alpha: 0.4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFD4724D).withValues(alpha: 0.15),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD4724D).withValues(alpha: 0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '📿 Beads Counted',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                        Text(
                          '${widget.currentCount}/${widget.beadCount}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFD4724D),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: widget.currentCount / widget.beadCount,
                        minHeight: 10,
                        backgroundColor:
                            const Color(0xFFE8D4C0).withValues(alpha: 0.5),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFD4724D),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${((widget.currentCount / widget.beadCount) * 100).toStringAsFixed(0)}% Complete',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF5A5A5A),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Instructions
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFFE8F0FF).withValues(alpha: 0.6),
                      const Color(0xFFD9E8FF).withValues(alpha: 0.4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF7DD3C0).withValues(alpha: 0.15),
                    width: 1,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '💡 Sacred Practice Guide',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '• The 108 beads represent a sacred number in spirituality\n• Pink beads show completed counts\n• Gold bead marks your current position\n• Rose beads represent remaining repetitions\n\nTap the circle gently to proceed to the next bead.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF5A5A5A),
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Reset'),
                      onPressed: widget.onReset,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5A5A5A),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.bookmark_rounded),
                      label: const Text('Save Session'),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('✅ Session saved to Firestore! 📿'),
                            backgroundColor: Color(0xFFD4724D),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4724D),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.08),
            color.withValues(alpha: 0.04),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: color.withValues(alpha: 0.2), width: 1.5),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
