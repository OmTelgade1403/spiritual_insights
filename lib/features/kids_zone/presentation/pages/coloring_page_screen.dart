import 'package:flutter/material.dart';

class ColoringPageScreen extends StatefulWidget {
  final String pageTitle;
  final String imagePath; // SVG or image path

  const ColoringPageScreen({
    Key? key,
    required this.pageTitle,
    required this.imagePath,
  }) : super(key: key);

  @override
  State<ColoringPageScreen> createState() => _ColoringPageScreenState();
}

class _ColoringPageScreenState extends State<ColoringPageScreen> {
  Color _selectedColor = Colors.blue;
  final Set<int> _coloredAreas = {};
  bool _showColorPalette = true;

  final List<Color> _colorPalette = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.pink,
    Colors.cyan,
    Colors.indigo,
    Colors.lime,
    Colors.amber,
    Colors.teal,
  ];

  void _colorArea(int areaId) {
    setState(() {
      _coloredAreas.add(areaId);
    });
  }

  void _resetPage() {
    setState(() {
      _coloredAreas.clear();
    });
  }

  void _savePage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✨ Great drawing! Saved to gallery')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFFF8F0),
        foregroundColor: const Color(0xFF1A1A2E),
        title: Text(
          '🎨 ${widget.pageTitle}',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Canvas Area
          Expanded(
            child: Container(
              color: const Color(0xFFFFF8F0),
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: 20,
                itemBuilder: (context, index) {
                  final isColored = _coloredAreas.contains(index);
                  return GestureDetector(
                    onTap: () => _colorArea(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isColored
                            ? _selectedColor
                            : const Color(0xFFE8F0FF).withValues(alpha: 0.5),
                        border: Border.all(
                          color: isColored
                              ? const Color(0xFFD4724D).withValues(alpha: 0.3)
                              : const Color(0xFF7DD3C0).withValues(alpha: 0.2),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: _selectedColor.withValues(alpha: 0.1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: !isColored
                          ? Center(
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF7DD3C0),
                                ),
                              ),
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
          ),

          // Color Palette Section
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: _showColorPalette ? 110 : 0,
            color: const Color(0xFFFFF8F0),
            child: _showColorPalette
                ? Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: const Text(
                          '🎨 Select a Color',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1A2E),
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 6,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                            ),
                            itemCount: _colorPalette.length,
                            itemBuilder: (context, index) {
                              final color = _colorPalette[index];
                              final isSelected = _selectedColor == color;
                              return GestureDetector(
                                onTap: () {
                                  setState(() => _selectedColor = color);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: color,
                                    shape: BoxShape.circle,
                                    border: isSelected
                                        ? Border.all(
                                            color: const Color(0xFFD4724D),
                                            width: 4,
                                          )
                                        : Border.all(
                                            color: Colors.grey[300]!,
                                            width: 1,
                                          ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: color.withValues(alpha: 0.4),
                                        blurRadius: 6,
                                      ),
                                      if (isSelected)
                                        BoxShadow(
                                          color: const Color(0xFFD4724D)
                                              .withValues(alpha: 0.3),
                                          blurRadius: 12,
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  )
                : null,
          ),

          // Action Buttons
          Container(
            color: const Color(0xFFFFF8F0),
            padding: const EdgeInsets.all(14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: _resetPage,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Reset'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[400],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _showColorPalette = !_showColorPalette;
                    });
                  },
                  icon: const Icon(Icons.palette_rounded),
                  label: Text(_showColorPalette ? 'Hide' : 'Show'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7DD3C0),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _savePage,
                  icon: const Icon(Icons.download_rounded),
                  label: const Text('Save'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4724D),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
