class DevotionalAIService {
  // Devotional AI - Only responds about spiritual/devotional topics
  static Future<String> getDevotionalResponse(String userMessage) async {
    // Mock AI response - Replace with real API
    final devotionalResponses = _getDevotionalResponses();

    final keywords = userMessage.toLowerCase().split(' ');

    // Find matching response based on keywords
    for (final entry in devotionalResponses) {
      for (final keyword in entry['keywords'] as List<String>) {
        if (keywords.contains(keyword)) {
          return entry['response'] as String;
        }
      }
    }

    // Default response for unknown queries
    return 'I am here to guide you on your spiritual path. Please ask me about meditation, mantras, yoga, devotion, sacred texts, or any spiritual practice. 🙏';
  }

  static List<Map<String, dynamic>> _getDevotionalResponses() {
    return [
      {
        'keywords': ['namaste', 'hello', 'hi', 'greetings'],
        'response':
            'Namaste! 🙏 Welcome to your spiritual journey. I am here to guide you through meditation, mantras, devotional practices, and sacred wisdom. How can I help you today on your spiritual path?',
      },
      {
        'keywords': ['mantra', 'chant', 'om'],
        'response':
            'The sacred mantra "OM" (ॐ) is the primordial sound of the universe. Chanting OM with focused intention helps calm the mind, purify the spirit, and connect with divine consciousness. Try chanting it 108 times each morning for spiritual awakening. ✨',
      },
      {
        'keywords': ['meditation', 'meditate'],
        'response':
            'Meditation is the gateway to inner peace. Sit in a quiet place, close your eyes, and focus on your breath. Let thoughts pass like clouds. Regular practice awakens your inner consciousness and connects you with the divine. Begin with just 5-10 minutes daily. 🧘‍♀️',
      },
      {
        'keywords': ['yoga', 'asana', 'pranayama'],
        'response':
            'Yoga is a sacred practice uniting body, mind, and spirit. Through asanas (poses), pranayama (breath control), and meditation, you cleanse your chakras and elevate your consciousness. Include yoga in your daily routine for spiritual transformation. 🕉️',
      },
      {
        'keywords': ['krishna', 'god', 'lord', 'bhagwan'],
        'response':
            'Lord Krishna is the embodiment of divine love, wisdom, and cosmic consciousness. His teachings in the Bhagavad Gita guide us through life\'s challenges. Meditate on Krishna\'s form, chant his names, and surrender to divine will. The more you connect with Krishna, the more you experience eternal joy. 💙',
      },
      {
        'keywords': ['devotion', 'bhakti', 'surrender'],
        'response':
            'Devotion (Bhakti) is the path of the heart. Through sincere love and surrender to the divine, you transcend ego and experience unconditional joy. Chant, pray, and serve with devotion. Dance, sing, and celebrate your love for the divine. Bhakti is the easiest path for modern souls. ❤️',
      },
      {
        'keywords': ['jap', 'japa', 'maala', 'mala'],
        'response':
            'Jap (chanting) is a powerful spiritual practice. Using a Jap Mala (108 beads), chant the name of your chosen deity or sacred mantra 108 times daily. This rhythmic practice purifies your mind, strengthens your connection with the divine, and brings prosperity and peace. 🔯',
      },
      {
        'keywords': ['hanuman', 'chalisa', 'hanuman chalisa'],
        'response':
            'Hanuman Chalisa is a 40-verse devotional hymn celebrating Lord Hanuman\'s devotion and courage. Chanting it daily removes obstacles, grants protection, and fills your heart with devotion. Hanuman represents pure devotion to the divine and is the ultimate embodiment of selfless service. 🔱',
      },
      {
        'keywords': ['bhagavad', 'gita'],
        'response':
            'The Bhagavad Gita is the supreme spiritual scripture that reveals the secrets of life, duty, and enlightenment. Through Lord Krishna\'s teachings to Arjuna, you learn about dharma (righteousness), karma (action), and the path to liberation (moksha). Read and meditate on its verses daily. 📖',
      },
      {
        'keywords': ['karma', 'action', 'duty'],
        'response':
            'Karma is the law of action and consequence. Perform your duties (Dharma) with dedication and detachment, without being attached to results. Surrender all fruits to the divine. This is the path of Karma Yoga taught in the Bhagavad Gita. Right action leads to spiritual evolution. ⚖️',
      },
      {
        'keywords': ['chakra', 'energy', 'kundalini'],
        'response':
            'Chakras are energy centers in your subtle body. There are 7 main chakras from the root (Muladhara) to the crown (Sahasrara). Through meditation, yoga, and chanting, you awaken and balance these chakras, unlocking divine wisdom and spiritual power. Kundalini awakening brings ultimate transformation. ⚡',
      },
      {
        'keywords': ['gratitude', 'thankful', 'thanks'],
        'response':
            'Gratitude is the highest spiritual practice. Thank the divine for every breath, every moment, every blessing in your life. Gratitude elevates your vibration, attracts abundance, and connects you directly to the source of all creation. Cultivate a grateful heart always. 🙏✨',
      },
      {
        'keywords': ['prayer', 'pray'],
        'response':
            'Prayer is direct communication with the divine. Through sincere prayer, you express your love, gratitude, and surrender. Prayer purifies your intentions, aligns you with divine will, and brings peace to your soul. Prayer combined with faith moves mountains. Pray from your heart. 🕯️',
      },
      {
        'keywords': ['moksha', 'liberation', 'enlightenment'],
        'response':
            'Moksha (liberation) is freedom from the cycle of birth and death. Enlightenment is the ultimate goal of all spiritual practices - realizing your true nature as divine consciousness. Through devotion, meditation, knowledge, and right action, you progress toward ultimate liberation. Your soul\'s journey is toward moksha. ✨🕉️',
      },
      {
        'keywords': ['ramayan', 'ramayana', 'rama', 'ram'],
        'response':
            'The Ramayana is the sacred epic of Lord Rama, the ideal husband, son, and king. It teaches virtues of righteousness (Dharma), loyalty, and devotion. Each character in the Ramayana represents a spiritual principle. Through Ramayan\'s story, learn the path of virtuous living. 🏹',
      },
      {
        'keywords': ['mahabharata', 'arjun', 'arjuna'],
        'response':
            'The Mahabharata is the world\'s longest epic, containing the immortal Bhagavad Gita. Through Arjuna\'s spiritual struggle and Krishna\'s divine wisdom, it reveals profound truths about duty, action, and the nature of reality. Study it to understand life\'s eternal questions. 🔮',
      },
      {
        'keywords': ['ayurveda', 'health', 'wellness'],
        'response':
            'Ayurveda is the ancient spiritual science of life and health. It balances your physical, mental, and spiritual energies through herbs, meditation, yoga, and right living. Treat your body as a temple of the divine through Ayurvedic practices. Health is wealth on the spiritual path. 🌿',
      },
      {
        'keywords': ['forgive', 'forgiveness', 'pardon'],
        'response':
            'Forgiveness is a powerful spiritual practice that frees both the forgiver and the forgiven. Let go of resentment and past hurts. When you forgive, you lighten your soul and align with divine compassion. Forgiveness is not about the other person—it\'s about liberating yourself. 💚',
      },
      {
        'keywords': ['fear', 'courage', 'brave'],
        'response':
            'Fear is the enemy of spiritual growth. Cultivate courage through faith in the divine. Remember that you are eternal consciousness temporarily in physical form. With this realization, all fears dissolve. Face life\'s challenges with devotion and courage. The divine protects those who trust. 🦁',
      },
      {
        'keywords': ['love', 'compassion', 'kindness'],
        'response':
            'Love is the ultimate spiritual force. Divine love flows through compassion, kindness, and service to all beings. See the divine spark in every soul. Love unconditionally without expecting returns. Through love, you become one with the universe and experience eternal bliss. ❤️✨',
      },
    ];
  }
}
