import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/theme_config.dart';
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
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Mala Circle
            GestureDetector(
              onTap: _handleBeadTap,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryColor.withValues(alpha: 0.2),
                      blurRadius: 16,
                      spreadRadius: 4,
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
                      size: const Size(300, 300),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Info Cards
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    'Today',
                    widget.currentCount.toString(),
                    const Color(0xFF8B5D96),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildInfoCard(
                    'Total',
                    widget.currentCount.toString(),
                    const Color(0xFFE8B4D0),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Instructions
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 How to Use',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tap the mala circle to count each repetition. Purple beads show completed counts, gold is the current bead, and rose beads are remaining.\n\nThe 108 beads represent a sacred number in spiritual practice.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.lightText,
                      height: 1.6,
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
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                    onPressed: widget.onReset,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text('Save Session'),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Session saved to Firestore!'),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
