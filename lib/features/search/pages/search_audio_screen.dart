import 'package:flutter/material.dart';
import 'package:spiritual_insights/config/theme_config.dart';
import 'package:spiritual_insights/services/api_service.dart';

class SearchAudioScreen extends StatefulWidget {
  const SearchAudioScreen({Key? key}) : super(key: key);

  @override
  State<SearchAudioScreen> createState() => _SearchAudioScreenState();
}

class _SearchAudioScreenState extends State<SearchAudioScreen> {
  final _searchController = TextEditingController();
  late Future<List<DevotionalAudio>> _audioFuture;
  String _selectedCategory = 'All';
  final List<String> _categories = [
    'All',
    'Mantras',
    'Bhajans',
    'Meditation',
    'Spiritual'
  ];

  @override
  void initState() {
    super.initState();
    _audioFuture = ApiService.fetchDevotionalAudio(query: '');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _audioFuture =
          ApiService.fetchDevotionalAudio(query: query.isEmpty ? '' : query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        title: const Text('Devotional Audio'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Search audio...',
                  prefixIcon:
                      const Icon(Icons.search, color: AppTheme.primaryColor),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                        color: AppTheme.secondaryColor, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Category Filter
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _categories.map((category) {
                    final isSelected = _selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() => _selectedCategory = category);
                        },
                        selectedColor: AppTheme.primaryColor,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : AppTheme.darkText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),

              // Audio List
              FutureBuilder<List<DevotionalAudio>>(
                future: _audioFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('No audio found'));
                  }

                  final audioList = snapshot.data!;
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: audioList.length,
                    itemBuilder: (context, index) {
                      final audio = audioList[index];
                      return _buildAudioCard(audio);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAudioCard(DevotionalAudio audio) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Playing: ${audio.title}')),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                ),
              ),
              child:
                  const Icon(Icons.music_note, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    audio.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.darkText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    audio.artist,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.lightText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${audio.duration.inMinutes}:${(audio.duration.inSeconds % 60).toString().padLeft(2, '0')} • ${audio.category}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.lightText,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Playing: ${audio.title}')),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.play_arrow,
                        color: AppTheme.primaryColor, size: 20),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    _showAlarmDialog(context, audio);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD4724D).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.alarm_add,
                        color: Color(0xFFD4724D), size: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAlarmDialog(BuildContext context, DevotionalAudio audio) {
    int selectedHour = 6;
    int selectedMinute = 0;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Set Alarm for Audio'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Audio: ${audio.title}',
              style: const TextStyle(fontSize: 12, color: Color(0xFF5A5A5A)),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Hour Picker
                Column(
                  children: [
                    const Text('Hour'),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: const Color(0xFFD4724D), width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              if (selectedHour > 0) selectedHour--;
                            },
                          ),
                          Text(
                            selectedHour.toString().padLeft(2, '0'),
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              if (selectedHour < 23) selectedHour++;
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Minute Picker
                Column(
                  children: [
                    const Text('Minute'),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: const Color(0xFFD4724D), width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              if (selectedMinute >= 5) {
                                selectedMinute -= 5;
                              } else {
                                selectedMinute = 55;
                              }
                            },
                          ),
                          Text(
                            selectedMinute.toString().padLeft(2, '0'),
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              if (selectedMinute < 55) {
                                selectedMinute += 5;
                              } else {
                                selectedMinute = 0;
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4724D),
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '🔔 Alarm set for ${selectedHour.toString().padLeft(2, '0')}:${selectedMinute.toString().padLeft(2, '0')} - "${audio.title}" will play',
                  ),
                  backgroundColor: const Color(0xFFD4724D),
                ),
              );
            },
            child: const Text('Set Alarm'),
          ),
        ],
      ),
    );
  }
}
