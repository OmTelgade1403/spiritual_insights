import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class KidsZoneScreen extends ConsumerWidget {
  const KidsZoneScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final horizontalPadding = isMobile ? 14.0 : 24.0;
    final verticalSpacing = isMobile ? 20.0 : 28.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kids Zone',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFF8B5A8F),
          ),
        ),
        elevation: 0,
        backgroundColor: const Color(0xFFFFF9F5),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF8B5A8F)),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFFFFF9F5),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome Banner
              _buildWelcomeBanner(context),
              SizedBox(height: verticalSpacing),

              // Divine Stories Section
              _buildSectionTitle(context, '✨ Divine Stories'),
              SizedBox(height: 14),
              _buildStoryCardsGrid(context),
              SizedBox(height: verticalSpacing),

              // Fun Activities Section
              _buildSectionTitle(context, '🎨 Fun Activities'),
              SizedBox(height: 14),
              _buildActivitiesGrid(context),
              SizedBox(height: verticalSpacing),

              // Safety Notice
              _buildSafetyNotice(context),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFB3D9), Color(0xFFFFE0B2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFB3D9).withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Welcome! 👋',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Color(0xFF6D4C7D),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Explore fun stories and learn about our beloved Gods ✨',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6D4C7D),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: Color(0xFF8B5A8F),
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildStoryCardsGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 0.95,
      children: const [
        _StoryCardWidget(
          emoji: '🦚',
          title: 'Krishna',
          subtitle: 'The Divine Cowherd',
          color: Color(0xFF9DCCFF),
          darkColor: Color(0xFF5B8FC7),
        ),
        _StoryCardWidget(
          emoji: '🏹',
          title: 'Ram',
          subtitle: 'The Warrior Prince',
          color: Color(0xFFFFB3B3),
          darkColor: Color(0xFFD9534F),
        ),
        _StoryCardWidget(
          emoji: '🐒',
          title: 'Hanuman',
          subtitle: 'The Devoted Warrior',
          color: Color(0xFFFFE0B2),
          darkColor: Color(0xFFC17817),
        ),
        _StoryCardWidget(
          emoji: '🐘',
          title: 'Ganesh',
          subtitle: 'The Remover of Obstacles',
          color: Color(0xFFFFEECD),
          darkColor: Color(0xFFA48939),
        ),
      ],
    );
  }

  Widget _buildActivitiesGrid(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 12,
      children: [
        _ActivityButtonWidget(
          emoji: '🎨',
          label: 'Coloring',
          color: const Color(0xFFFF9999),
          darkColor: const Color(0xFFC74545),
        ),
        _ActivityButtonWidget(
          emoji: '🎬',
          label: 'Videos',
          color: const Color(0xFF99E5D3),
          darkColor: const Color(0xFF3FA796),
        ),
        _ActivityButtonWidget(
          emoji: '🎵',
          label: 'Songs',
          color: const Color(0xFFFFE699),
          darkColor: const Color(0xFFC9A961),
        ),
        _ActivityButtonWidget(
          emoji: '📚',
          label: 'Books',
          color: const Color(0xFFE6B3FF),
          darkColor: const Color(0xFF9D5FA3),
        ),
      ],
    );
  }

  Widget _buildSafetyNotice(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F2FD),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF90CAF9),
          width: 2,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Text(
              '🛡️',
              style: TextStyle(fontSize: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Safe & Ad-Free',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1564C0),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'No external links or ads. Pure spiritual stories for kids!',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF1564C0).withValues(alpha: 0.8),
                    height: 1.3,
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

// Story Card Widget
class _StoryCardWidget extends StatefulWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final Color darkColor;

  const _StoryCardWidget({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.darkColor,
  });

  @override
  State<_StoryCardWidget> createState() => _StoryCardWidgetState();
}

class _StoryCardWidgetState extends State<_StoryCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _controller.forward();
  void _onTapUp(_) {
    _controller.reverse();
    _showStorySnackbar();
  }

  void _showStorySnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening ${widget.title}\'s Story...'),
        duration: const Duration(milliseconds: 600),
        backgroundColor: widget.darkColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: () => _controller.reverse(),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [widget.color, widget.color.withValues(alpha: 0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: widget.darkColor.withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Emoji - centered
                Text(
                  widget.emoji,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 40),
                ),
                const SizedBox(height: 8),
                // Title
                Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: widget.darkColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 4),
                // Description/Subtitle
                Flexible(
                  child: Text(
                    widget.subtitle,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: widget.darkColor.withValues(alpha: 0.75),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                      letterSpacing: 0.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Activity Button Widget
class _ActivityButtonWidget extends StatefulWidget {
  final String emoji;
  final String label;
  final Color color;
  final Color darkColor;

  const _ActivityButtonWidget({
    required this.emoji,
    required this.label,
    required this.color,
    required this.darkColor,
  });

  @override
  State<_ActivityButtonWidget> createState() => _ActivityButtonWidgetState();
}

class _ActivityButtonWidgetState extends State<_ActivityButtonWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(_) => _controller.forward();
  void _onTapUp(_) {
    _controller.reverse();
    _showActivitySnackbar();
  }

  void _showActivitySnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening ${widget.label}...'),
        duration: const Duration(milliseconds: 600),
        backgroundColor: widget.darkColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: () => _controller.reverse(),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: widget.color.withValues(alpha: 0.25),
            border: Border.all(
              color: widget.darkColor,
              width: 2.5,
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: widget.darkColor.withValues(alpha: 0.1),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.emoji,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: TextStyle(
                  color: widget.darkColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
