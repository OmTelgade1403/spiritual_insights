import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/theme_config.dart';

class DevotionalAlarmScreen extends ConsumerStatefulWidget {
  const DevotionalAlarmScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<DevotionalAlarmScreen> createState() =>
      _DevotionalAlarmScreenState();
}

class _DevotionalAlarmScreenState extends ConsumerState<DevotionalAlarmScreen> {
  TimeOfDay _selectedTime = TimeOfDay.now();
  String? _selectedSong;
  bool _isEnabled = false;

  final List<String> _devotionalSongs = [
    'Hanuman Chalisa',
    'Gayatri Mantra',
    'Mahakal Mantra',
    'Krishna Bhajan',
    'Durga Saptashati',
    'Shiva Tandava Stotram',
    'Vishnu Sahasranama',
    'Devi Mahatmyam',
    'Maha Mrityunjaya Mantra',
    'Asatoma Sadgamaya',
  ];

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() => _selectedTime = picked);
    }
  }

  void _saveAlarm() {
    if (_selectedSong == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a song')),
      );
      return;
    }

    // TODO: Save to Firestore
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Alarm set for ${_selectedTime.format(context)} - $_selectedSong',
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppTheme.backgroundColor,
        title: const Text('Set Devotional Alarm'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time Selection
            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.access_time, color: AppTheme.primaryColor),
                title: const Text('Alarm Time'),
                subtitle: Text(_selectedTime.format(context)),
                trailing: const Icon(Icons.chevron_right),
                onTap: _selectTime,
              ),
            ),
            const SizedBox(height: 20),

            // Song Selection
            Text(
              'Select Devotional Song',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Card(
              child: DropdownButtonFormField<String>(
                value: _selectedSong,
                hint: const Text('Choose a song'),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  border: InputBorder.none,
                  prefixIcon: const Icon(Icons.music_note,
                      color: AppTheme.primaryColor),
                ),
                items: _devotionalSongs
                    .map((song) => DropdownMenuItem(
                          value: song,
                          child: Text(song),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() => _selectedSong = value);
                },
              ),
            ),
            const SizedBox(height: 20),

            // Label
            Text(
              'Alarm Label (Optional)',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Card(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'e.g., Morning Chanting',
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  prefixIcon:
                      const Icon(Icons.label, color: AppTheme.primaryColor),
                ),
                onChanged: (value) {
                  // Handle alarm label input
                },
              ),
            ),
            const SizedBox(height: 20),

            // Repeat Options
            Text(
              'Repeat',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: ['Daily', 'Weekdays', 'Weekends', 'Custom']
                  .map((option) => FilterChip(
                        label: Text(option),
                        selected: false,
                        onSelected: (selected) {},
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),

            // Enable Toggle
            SwitchListTile(
              title: const Text('Enable Alarm'),
              value: _isEnabled,
              activeColor: AppTheme.primaryColor,
              onChanged: (value) => setState(() => _isEnabled = value),
            ),
            const SizedBox(height: 32),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveAlarm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Save Alarm',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
