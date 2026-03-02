import 'package:flutter/material.dart';
import 'package:spiritual_insights/config/theme_config.dart';

/// AI Guide Message Model
class AiMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  AiMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class AiGuideScreen extends StatefulWidget {
  const AiGuideScreen({Key? key}) : super(key: key);

  @override
  State<AiGuideScreen> createState() => _AiGuideScreenState();
}

class _AiGuideScreenState extends State<AiGuideScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<AiMessage> _messages = [
    AiMessage(
      text:
          'Namaskar! 🙏 I am your AI Spiritual Guide. I am here to help you understand mantras, shlokas, spiritual stories, and provide daily guidance. What would you like to know today?',
      isUser: false,
      timestamp: DateTime.now(),
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.isEmpty) return;

    final userMessage = AiMessage(
      text: _messageController.text,
      isUser: true,
      timestamp: DateTime.now(),
    );
    setState(() {
      _messages.add(userMessage);
    });

    _messageController.clear();

    // Simulate AI response with a delay
    Future.delayed(const Duration(seconds: 1), () {
      final response = _generateAiResponse(userMessage.text);
      setState(() {
        _messages.add(response);
      });
    });
  }

  AiMessage _generateAiResponse(String userInput) {
    // Sample responses (in production, this would call Firebase Cloud Functions)
    final lowerInput = userInput.toLowerCase();

    String responseText = '';

    if (lowerInput.contains('mantra') || lowerInput.contains('om')) {
      responseText =
          '"ॐ नमः शिवाय" (Om Namah Shivaya) is among the most powerful mantras in Hinduism. It means "I bow to Shiva" - representing the dissolution of ego and inner purification. Chanting this mantra 108 times cultivates mental clarity and spiritual awakening.';
    } else if (lowerInput.contains('krishna')) {
      responseText =
          'Krishna, the divine avatar, embodies love, wisdom, and playfulness. His teachings in the Bhagavad Gita guide us on dharma (duty) and the path to spiritual enlightenment. Krishna\'s flute represents the divine call to our souls.';
    } else if (lowerInput.contains('meditation') ||
        lowerInput.contains('peace')) {
      responseText =
          'Meditation is a journey inward. Start with 5-10 minutes daily in a calm space. Focus on your breath - in through the nose, out through the mouth. Let thoughts pass like clouds. With consistent practice, you\'ll discover inner peace and clarity.';
    } else if (lowerInput.contains('bhagavad gita')) {
      responseText =
          'The Bhagavad Gita is a 700-verse Hindu scripture within the Mahabharata. It contains conversations between Prince Arjuna and Lord Krishna about duty, action, and the path to enlightenment. It\'s relevant for spiritual seekers of all faiths.';
    } else {
      responseText =
          'That\'s a great question! 🙏 I found that meditation and mindfulness help us understand such deeper aspects of spirituality. Would you like to explore specific mantras, stories of deities, or meditation techniques?';
    }

    return AiMessage(
      text: responseText,
      isUser: false,
      timestamp: DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Spiritual Guide'),
        elevation: 0,
        backgroundColor: AppTheme.backgroundColor,
        foregroundColor: AppTheme.darkText,
      ),
      body: Column(
        children: [
          // Messages List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),

          // Input Area
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Ask about mantras, stories, or guidance...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF5F5F5),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FloatingActionButton(
                    mini: true,
                    onPressed: _sendMessage,
                    backgroundColor: AppTheme.primaryColor,
                    child: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(AiMessage message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: message.isUser ? AppTheme.primaryColor : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(16),
          border: message.isUser
              ? null
              : Border.all(color: const Color(0xFFE0E0E0), width: 1),
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: message.isUser ? Colors.white : AppTheme.darkText,
            fontSize: 14,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
