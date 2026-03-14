import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/theme_config.dart';

class JapReminderScreen extends ConsumerStatefulWidget {
  const JapReminderScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<JapReminderScreen> createState() => _JapReminderScreenState();
}

class _JapReminderScreenState extends ConsumerState<JapReminderScreen> {
  TimeOfDay _selectedTime = TimeOfDay.now();
  int _reminderFrequency = 1; // hours
  bool _isEnabled = true;
  String? _selectedMantra;

  final List<String> _mantras = [
    'Hare Krishna',
    'Om Namah Shivaya',
    'Gayatri Mantra',
    'Maha Mrityunjaya',
    'Hanuman Chalisa',
    'Shema Israel',
    'Meditations',
    'Breathing Exercises',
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

  void _saveReminder() {
    if (_selectedMantra == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a mantra')),
      );
      return;
    }

    // TODO: Save to Firestore with scheduling
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Reminder set for every $_reminderFrequency hour(s) starting at ${_selectedTime.format(context)}',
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
        title: const Text('Set Jap Reminder'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Start Time
            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.access_time, color: AppTheme.primaryColor),
                title: const Text('Start Time'),
                subtitle: Text(_selectedTime.format(context)),
                trailing: const Icon(Icons.chevron_right),
                onTap: _selectTime,
              ),
            ),
            const SizedBox(height: 20),

            // Reminder Frequency
            Text(
              'Reminder Frequency',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Slider(
                      value: _reminderFrequency.toDouble(),
                      min: 1,
                      max: 12,
                      divisions: 11,
                      label: '$_reminderFrequency hour(s)',
                      activeColor: AppTheme.primaryColor,
                      onChanged: (value) {
                        setState(() => _reminderFrequency = value.toInt());
                      },
                    ),
                    Text(
                      'Remind me every $_reminderFrequency hour(s)',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Select Mantra
            Text(
              'Select Mantra/Practice',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Card(
              child: DropdownButtonFormField<String>(
                value: _selectedMantra,
                hint: const Text('Choose a mantra'),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  border: InputBorder.none,
                  prefixIcon: const Icon(Icons.psychology,
                      color: AppTheme.primaryColor),
                ),
                items: _mantras
                    .map((mantra) => DropdownMenuItem(
                          value: mantra,
                          child: Text(mantra),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() => _selectedMantra = value);
                },
              ),
            ),
            const SizedBox(height: 20),

            // Audio Notification
            Card(
              child: SwitchListTile(
                title: const Text('Play Audio Notification'),
                subtitle: const Text('Enables sound when reminder triggers'),
                value: true,
                activeColor: AppTheme.primaryColor,
                onChanged: (value) {},
              ),
            ),
            const SizedBox(height: 12),

            // Vibration
            Card(
              child: SwitchListTile(
                title: const Text('Vibration'),
                subtitle: const Text('Vibrate device on reminder'),
                value: true,
                activeColor: AppTheme.primaryColor,
                onChanged: (value) {},
              ),
            ),
            const SizedBox(height: 20),

            // Enable/Disable
            Text(
              'Status',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Card(
              child: SwitchListTile(
                title: const Text('Enable Reminder'),
                value: _isEnabled,
                activeColor: AppTheme.primaryColor,
                onChanged: (value) => setState(() => _isEnabled = value),
              ),
            ),
            const SizedBox(height: 32),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveReminder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Save Reminder',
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
