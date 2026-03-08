class AudioConstants {
  // Stotras & Chants
  static const List<Map<String, String>> stotras = [
    {
      'title': 'Hanuman Chalisa',
      'duration': '13:45',
      'language': 'Hindi',
      'description':
          'An evocative 40-verse hymn devoted to Hanuman, the monkey deity.',
    },
    {
      'title': 'Ganpati Atharvashirsha',
      'duration': '8:20',
      'language': 'Sanskrit',
      'description': 'Ancient Vedic hymn dedicated to Lord Ganesh.',
    },
    {
      'title': 'Kalbhairav Ashtakam',
      'duration': '11:15',
      'language': 'Sanskrit',
      'description':
          'Eight-verse hymn to Kalbhairav, the fierce form of Shiva.',
    },
    {
      'title': 'Ram Raksha Stotra',
      'duration': '14:30',
      'language': 'Sanskrit',
      'description': 'Protective hymn dedicated to Lord Rama.',
    },
    {
      'title': 'Shiv Tandav Stotram',
      'duration': '10:45',
      'language': 'Sanskrit',
      'description': 'Hymn celebrating the cosmic dance of Shiva.',
    },
    {
      'title': 'Maruti Stotra',
      'duration': '12:00',
      'language': 'Sanskrit',
      'description': 'Devotional hymn to Hanuman in his fierce form.',
    },
  ];

  // Bhajans
  static const List<Map<String, String>> bhajans = [
    {
      'title': 'Achyutam Keshavam',
      'duration': '6:20',
      'language': 'Sanskrit',
      'description': 'Classic devotional hymn to Krishna.',
    },
    {
      'title': 'Payoji Maine Ram Ratan Dhan Payo',
      'duration': '7:15',
      'language': 'Hindi',
      'description': 'Beautiful devotional song by Saint Mirabai.',
    },
    {
      'title': 'Vaishnav Jan To',
      'duration': '5:45',
      'language': 'Gujarati',
      'description': 'Famous bhajan by Narsinh Mehta, adopted by Gandhi.',
    },
  ];

  // Marathi Abhang
  static const List<Map<String, String>> marathiAbhang = [
    {
      'title': 'Kanada Raja Pandharicha',
      'duration': '9:15',
      'language': 'Marathi',
      'description': 'Devotional abhang dedicated to Pandhuranga (Krishna).',
    },
    {
      'title': 'Omkar Swarupa',
      'duration': '7:40',
      'language': 'Marathi',
      'description': 'Abhang celebrating the divine sound of Om.',
    },
    {
      'title': 'Abir Gulal Udhalit Rang',
      'duration': '6:30',
      'language': 'Marathi',
      'description': 'Festive abhang for Holi celebrations.',
    },
    {
      'title': 'Majhe Maher Pandhari',
      'duration': '8:20',
      'language': 'Marathi',
      'description': 'Emotional abhang expressing devotion to Pandharpur.',
    },
  ];

  // Mantras
  static const List<Map<String, String>> mantras = [
    {
      'title': 'Gayatri Mantra',
      'duration': '4:32',
      'language': 'Sanskrit',
      'description': 'Most sacred mantra, invocation to the sun god.',
    },
    {
      'title': 'Mahamrityunjaya Mantra',
      'duration': '5:20',
      'language': 'Sanskrit',
      'description': 'Mantra for longevity and health, taught by Shiva.',
    },
    {
      'title': 'Om Namah Shivaya',
      'duration': '3:45',
      'language': 'Sanskrit',
      'description': 'Powerful mantra for meditation and inner peace.',
    },
    {
      'title': 'Hare Krishna Mahamantra',
      'duration': '6:10',
      'language': 'Sanskrit',
      'description': 'Maha mantra chanted in Kali Yuga.',
    },
    {
      'title': 'Swami Samarth Tarak Mantra',
      'duration': '5:55',
      'language': 'Sanskrit',
      'description': 'Mantra of liberation taught by Swami Samarth.',
    },
  ];

  // Aarti
  static const List<Map<String, String>> aarti = [
    {
      'title': 'Om Jai Jagdish Hare',
      'duration': '4:55',
      'language': 'Hindi',
      'description': 'Universal aarti for supreme consciousness.',
    },
    {
      'title': 'Jai Ganesh Deva',
      'duration': '5:20',
      'language': 'Hindi',
      'description': 'Aarti dedicated to Lord Ganesh.',
    },
    {
      'title': 'Sukhkarta Dukhharta',
      'duration': '4:40',
      'language': 'Hindi',
      'description': 'Aarti to the remover of sorrows and giver of happiness.',
    },
    {
      'title': 'Lavthavti Vikrala',
      'duration': '6:15',
      'language': 'Marathi',
      'description': 'Traditional Marathi aarti.',
    },
    {
      'title': 'Yuge Atthavis',
      'duration': '5:50',
      'language': 'Marathi',
      'description': 'Marathi devotional aarti.',
    },
    {
      'title': 'Durge Durghat Bhari',
      'duration': '7:10',
      'language': 'Marathi',
      'description': 'Aarti to Goddess Durga in distress.',
    },
  ];

  // Get all audio by category
  static List<Map<String, String>> getAudioByCategory(String category) {
    switch (category) {
      case 'stotras':
        return stotras;
      case 'bhajans':
        return bhajans;
      case 'abhang':
        return marathiAbhang;
      case 'mantras':
        return mantras;
      case 'aarti':
        return aarti;
      default:
        return [];
    }
  }

  // Get all audio
  static List<Map<String, String>> getAllAudio() {
    return [
      ...stotras,
      ...bhajans,
      ...marathiAbhang,
      ...mantras,
      ...aarti,
    ];
  }
}
