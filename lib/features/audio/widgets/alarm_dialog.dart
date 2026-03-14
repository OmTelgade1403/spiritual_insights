import 'package:flutter/material.dart';
import '../services/alarm_manager.dart';

class AlarmDialog extends StatefulWidget {
  final String trackName;
  final String trackUrl;

  const AlarmDialog({Key? key, required this.trackName, required this.trackUrl})
      : super(key: key);

  @override
  State<AlarmDialog> createState() => _AlarmDialogState();
}

class _AlarmDialogState extends State<AlarmDialog> {
  TimeOfDay _selectedTime = TimeOfDay.now();
  bool _repeatDaily = true;

  static const Color saffronDark = Color(0xFFD35400);

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: saffronDark,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _saveAlarm() {
    final now = DateTime.now();
    final scheduleTime = DateTime(
      now.year,
      now.month,
      now.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final alarmId = DateTime.now().millisecondsSinceEpoch % 10000;

    SpiritualAlarmService().scheduleSpiritualAlarm(
      id: alarmId,
      title: 'Spiritual Routine',
      trackName: widget.trackName,
      scheduledTime: scheduleTime,
      audioPath: widget.trackUrl,
      repeatDaily: _repeatDaily,
    );

    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Alarm set for ${_selectedTime.format(context)}'),
        backgroundColor: saffronDark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text('Set Spiritual Alarm',
          style: TextStyle(color: saffronDark, fontWeight: FontWeight.bold)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Play: ${widget.trackName}',
              style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 20),
          InkWell(
            onTap: () => _selectTime(context),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              decoration: BoxDecoration(
                border: Border.all(color: saffronDark),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _selectedTime.format(context),
                style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: saffronDark),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Repeat Daily'),
            activeThumbColor: saffronDark,
            value: _repeatDaily,
            onChanged: (bool value) {
              setState(() {
                _repeatDaily = value;
              });
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: saffronDark,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: _saveAlarm,
          child: const Text('Set Alarm'),
        ),
      ],
    );
  }
}
