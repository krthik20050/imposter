import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class SettingsSheet extends StatefulWidget {
  final Map<String, dynamic> initialSettings;
  final Function(Map<String, dynamic>) onSettingsChanged;

  const SettingsSheet({
    super.key,
    required this.initialSettings,
    required this.onSettingsChanged,
  });

  @override
  State<SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<SettingsSheet> {
  late Map<String, dynamic> _settings;

  @override
  void initState() {
    super.initState();
    _settings = Map<String, dynamic>.from(widget.initialSettings);
  }

  void _updateSetting(String key, dynamic value) {
    setState(() => _settings[key] = value);
    widget.onSettingsChanged(_settings);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'GAME SETTINGS',
                  style: TextStyle(
                    color: AppColors.purple,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: AppColors.textSecondary),
                ),
              ],
            ),
            const Divider(color: AppColors.border, height: 32),

            // Player Count
            _buildSectionTitle('PLAYER COUNT: ${_settings['playerCount']}'),
            Slider(
              value: (_settings['playerCount'] as int).toDouble(),
              min: 3,
              max: 12,
              divisions: 9,
              activeColor: AppColors.purple,
              onChanged: (val) => _updateSetting('playerCount', val.toInt()),
            ),

            // Imposter Count
            _buildSectionTitle('IMPOSTER COUNT'),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 1, label: Text('1')),
                ButtonSegment(value: 2, label: Text('2')),
              ],
              selected: {(_settings['imposterCount'] as int)},
              onSelectionChanged: (val) => _updateSetting('imposterCount', val.first),
              style: _segmentedButtonStyle(),
            ),
            const SizedBox(height: 16),

            // Rounds
            _buildSectionTitle('NUMBER OF ROUNDS'),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 3, label: Text('3')),
                ButtonSegment(value: 5, label: Text('5')),
                ButtonSegment(value: 10, label: Text('10')),
              ],
              selected: {(_settings['roundCount'] as int)},
              onSelectionChanged: (val) => _updateSetting('roundCount', val.first),
              style: _segmentedButtonStyle(),
            ),
            const SizedBox(height: 16),

            // Speaking Time
            _buildSectionTitle('SPEAKING TIME'),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 30, label: Text('30s')),
                ButtonSegment(value: 45, label: Text('45s')),
                ButtonSegment(value: 60, label: Text('60s')),
              ],
              selected: {(_settings['speakingTime'] as int)},
              onSelectionChanged: (val) => _updateSetting('speakingTime', val.first),
              style: _segmentedButtonStyle(),
            ),
            const SizedBox(height: 16),

            // Voting Time
            _buildSectionTitle('VOTING TIMER'),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 5, label: Text('5s')),
                ButtonSegment(value: 10, label: Text('10s')),
              ],
              selected: {(_settings['votingTime'] as int)},
              onSelectionChanged: (val) => _updateSetting('votingTime', val.first),
              style: _segmentedButtonStyle(),
            ),
            const SizedBox(height: 16),

            // Toggles
            _buildToggle('MYSTERY MODE', 'mysteryMode'),
            _buildToggle('KNOCKOUT MODE', 'knockoutMode'),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildToggle(String title, String key) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        Switch(
          value: _settings[key] as bool,
          activeTrackColor: AppColors.purple,
          onChanged: (val) => _updateSetting(key, val),
        ),
      ],
    );
  }

  ButtonStyle _segmentedButtonStyle() {
    return SegmentedButton.styleFrom(
      backgroundColor: AppColors.card,
      selectedBackgroundColor: AppColors.purple,
      selectedForegroundColor: Colors.white,
      foregroundColor: AppColors.textSecondary,
      side: const BorderSide(color: AppColors.border),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
