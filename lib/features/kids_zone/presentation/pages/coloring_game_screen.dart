import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ColoringGameScreen extends ConsumerStatefulWidget {
  final String pageId;
  final String title;

  const ColoringGameScreen({
    Key? key,
    required this.pageId,
    required this.title,
  }) : super(key: key);

  @override
  ConsumerState<ColoringGameScreen> createState() => _ColoringGameScreenState();
}

class _ColoringGameScreenState extends ConsumerState<ColoringGameScreen> {
  Color _selectedColor = Colors.red;
  late ColoringPainter _painter;

  @override
  void initState() {
    super.initState();
    _painter = ColoringPainter();
  }

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.red,
      Colors.yellow,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.pink,
      Colors.brown,
      Colors.grey,
      Colors.black,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color(0xFFFFF5E6),
        foregroundColor: const Color(0xFFFF6B6B),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFFFF5E6),
      body: Column(
        children: [
          // Coloring Canvas
          Expanded(
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  _painter.addPoint(details.globalPosition);
                });
              },
              onPanEnd: (details) {
                _painter.endStroke();
              },
              child: CustomPaint(
                painter: _painter,
                size: Size.infinite,
              ),
            ),
          ),
          // Color Palette
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: colors.map((color) {
                      final isSelected = _selectedColor == color;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedColor = color;
                              _painter.setColor(color);
                            });
                          },
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? Colors.black : Colors.grey,
                                width: isSelected ? 3 : 1,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: color.withValues(alpha: 0.5),
                                        blurRadius: 8,
                                      )
                                    ]
                                  : [],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() => _painter.clear());
                      },
                      icon: const Icon(Icons.delete),
                      label: const Text('Clear'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() => _painter.undo());
                      },
                      icon: const Icon(Icons.undo),
                      label: const Text('Undo'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Show completion dialog
                        _showCompletionDialog();
                      },
                      icon: const Icon(Icons.check_circle),
                      label: const Text('Done'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6B6B),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('🎉 Great Job!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('You completed the coloring page!'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 32,
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('More Colors'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B6B),
            ),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
}

class ColoringPainter extends CustomPainter {
  final List<List<Offset>> strokes = [];
  final List<Color> strokeColors = [];
  Color _currentColor = Colors.red;

  void addPoint(Offset point) {
    if (strokes.isEmpty || strokes.last.isEmpty) {
      strokes.add([]);
      strokeColors.add(_currentColor);
    }
    strokes.last.add(point);
  }

  void endStroke() {
    if (strokes.isNotEmpty && strokes.last.isEmpty) {
      strokes.removeAt(strokes.length - 1);
      strokeColors.removeAt(strokeColors.length - 1);
    }
  }

  void setColor(Color color) {
    _currentColor = color;
  }

  void undo() {
    if (strokes.isNotEmpty) {
      strokes.removeAt(strokes.length - 1);
      strokeColors.removeAt(strokeColors.length - 1);
    }
  }

  void clear() {
    strokes.clear();
    strokeColors.clear();
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Draw white background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = Colors.white,
    );

    // Draw strokes
    for (int i = 0; i < strokes.length; i++) {
      final stroke = strokes[i];
      if (stroke.length < 2) continue;

      for (int j = 0; j < stroke.length - 1; j++) {
        canvas.drawLine(
          stroke[j],
          stroke[j + 1],
          Paint()
            ..color = strokeColors[i]
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..strokeWidth = 8,
        );
      }
    }
  }

  @override
  bool shouldRepaint(ColoringPainter oldDelegate) => true;
}
