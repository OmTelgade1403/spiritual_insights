import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/features/kids_zone/presentation/pages/coloring_game_screen.dart';

class ColoringModuleScreen extends ConsumerWidget {
  const ColoringModuleScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎨 Coloring Book'),
        backgroundColor: const Color(0xFFFFF5E6),
        foregroundColor: const Color(0xFFFF6B6B),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFFFF5E6),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ganpati Coloring Module
            const Text(
              '🐘 Ganpati Coloring',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF6B6B),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildGanpatiCard(
                    context,
                    'Ganpati Sitting',
                    'Lord Ganesh in meditation pose',
                    0,
                  ),
                  const SizedBox(width: 12),
                  _buildGanpatiCard(
                    context,
                    'Dancing Ganpati',
                    'Cheerful Ganpati in dance pose',
                    1,
                  ),
                  const SizedBox(width: 12),
                  _buildGanpatiCard(
                    context,
                    'Cute Cartoon Ganpati',
                    'Friendly version of Ganpati',
                    2,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Number-Based Coloring Module
            const Text(
              '🔢 Number-Based Coloring',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF6B6B),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Learn while you color!',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF6B6B),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Follow the numbers to color each section:',
                      style: TextStyle(fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildNumberColor('1', Colors.red),
                        _buildNumberColor('2', Colors.yellow),
                        _buildNumberColor('3', Colors.blue),
                        _buildNumberColor('4', Colors.green),
                        _buildNumberColor('5', Colors.orange),
                        _buildNumberColor('6', Colors.purple),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 100,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ColoringGameScreen(
                        pageId: 'number_based_1',
                        title: 'Number Coloring - Level 1',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B6B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Start Number Coloring',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildGanpatiCard(
    BuildContext context,
    String title,
    String description,
    int index,
  ) {
    final colors = [
      const Color(0xFF4ECDC4),
      const Color(0xFFFF6B6B),
      const Color(0xFFFFE66D),
    ];

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ColoringGameScreen(
              pageId: 'ganpati_$index',
              title: title,
            ),
          ),
        );
      },
      child: Container(
        width: 150,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colors[index], colors[index].withValues(alpha: 0.6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: colors[index].withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '🐘',
              style: TextStyle(fontSize: 48),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberColor(String number, Color color) {
    return Column(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          number,
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }
}
