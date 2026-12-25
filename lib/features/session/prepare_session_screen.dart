import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/room_image.dart';
import '../../data/app_store.dart';
import 'live_session_screen.dart';

/// A short, calm check before the visit: how long, and what mood.
class PrepareSessionScreen extends StatefulWidget {
  const PrepareSessionScreen({super.key, required this.roomId});

  final String roomId;

  @override
  State<PrepareSessionScreen> createState() => _PrepareSessionScreenState();
}

class _PrepareSessionScreenState extends State<PrepareSessionScreen> {
  int _minutes = 15;
  String _mood = 'Calm';
  bool _sound = true;

  Widget _choices<T>(
    List<T> values,
    T selected,
    String Function(T) label,
    ValueChanged<T> onPick,
  ) {
    return Wrap(
      spacing: 8,
      children: [
        for (final value in values)
          ChoiceChip(
            label: Text(label(value), style: AppText.body()),
            selected: value == selected,
            selectedColor: AppColors.mist,
            backgroundColor: AppColors.white,
            materialTapTargetSize: MaterialTapTargetSize.padded,
            onSelected: (_) => setState(() => onPick(value)),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final room = store.room(widget.roomId);
    if (room == null) return const Scaffold();
    final heading = AppText.body(weight: FontWeight.w600);

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        title: Text('Prepare the visit', style: AppText.heading(18)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  RoomImage(room.cover, height: 170),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(room.name, style: AppText.heading(20)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'This demo shows Mom’s view on your phone. No headset is '
              'connected.',
              style: AppText.body(color: AppColors.softText),
            ),
            const SizedBox(height: 20),
            Text('How long?', style: heading),
            const SizedBox(height: 8),
            _choices(
              const [10, 15, 20],
              _minutes,
              (m) => '$m min',
              (m) => _minutes = m,
            ),
            const SizedBox(height: 20),
            Text('Mood', style: heading),
            const SizedBox(height: 8),
            _choices(
              const ['Calm', 'Cheerful', 'Nostalgic'],
              _mood,
              (m) => m,
              (m) => _mood = m,
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('Background sound', style: heading),
              value: _sound,
              activeThumbColor: AppColors.sage,
              onChanged: (value) => setState(() => _sound = value),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: PrimaryButton(
            label: 'Begin session',
            color: AppColors.forest,
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => LiveSessionScreen(
                  roomId: widget.roomId,
                  minutes: _minutes,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
