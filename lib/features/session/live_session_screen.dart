import 'dart:async';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/room_image.dart';
import '../../core/widgets/sheets.dart';
import '../../data/app_store.dart';
import '../../data/models/home_data.dart';
import '../preview/preview_3d_screen.dart';
import 'coming_back_screen.dart';
import 'feeling_picker.dart';

class LiveSessionScreen extends StatefulWidget {
  const LiveSessionScreen({
    super.key,
    required this.roomId,
    required this.minutes,
  });

  final String roomId;
  final int minutes;

  @override
  State<LiveSessionScreen> createState() => _LiveSessionScreenState();
}

class _LiveSessionScreenState extends State<LiveSessionScreen> {
  final _started = DateTime.now();
  late final Timer _timer;
  Feeling _feeling = Feeling.atEase;
  final _shown = <String>{};
  bool _ended = false;

  Duration get _elapsed => DateTime.now().difference(_started);

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_elapsed.inSeconds >= widget.minutes * 60) {
        _stop();
      } else {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _stop() {
    if (_ended) return;
    _ended = true;
    _timer.cancel();
    final navigator = Navigator.of(context);
    navigator.popUntil((route) => route == ModalRoute.of(context));
    navigator.pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ComingBackScreen(
          roomId: widget.roomId,
          minutes: (_elapsed.inSeconds / 60).ceil(),
          feeling: _feeling,
          shown: _shown.toList(),
        ),
      ),
    );
  }

  /// Shows Mom's memory of one kind, if the room has one.
  void _show(MemoryKind kind, String name) {
    final memories = store.room(widget.roomId)?.memories ?? [];
    final matches = memories.where((m) => m.kind == kind);
    if (matches.isEmpty) {
      showMessage(context, 'This room has no $name yet.');
      return;
    }
    final memory = matches.first;
    _shown.add(memory.text);
    showAppSheet<void>(
      context,
      title: 'From ${memory.from}',
      children: (_) => [
        if (memory.image != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: RoomImage(memory.image!, height: 260),
          ),
          const SizedBox(height: 12),
        ],
        Text(memory.text, style: AppText.body()),
        if (kind == MemoryKind.song || kind == MemoryKind.voice)
          Text(
            'Sound is not part of this demo. Hum or read it to her.',
            style: AppText.body(size: 14, color: AppColors.softText),
          ),
      ],
    );
  }

  static String _clock(Duration d) =>
      '${d.inMinutes.toString().padLeft(2, '0')}:'
      '${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final room = store.room(widget.roomId);
    if (room == null) return const Scaffold();
    final total = Duration(minutes: widget.minutes);
    final label = AppText.body(weight: FontWeight.w600);

    return PopScope(
      // Leaving must be deliberate, through "Stop session".
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.circle,
                          size: 12,
                          color: AppColors.sage,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text('Session live', style: label)),
                        Text(
                          '${_clock(_elapsed)} / ${_clock(total)}',
                          style: label,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Mom’s view · drag to look around', style: label),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: SizedBox(
                        height: 300,
                        child: Room3dView(
                          photos: room.photos,
                          memories: room.memories,
                        ),
                      ),
                    ),
                    LinearProgressIndicator(
                      value: (_elapsed.inSeconds / total.inSeconds).clamp(0, 1),
                      color: AppColors.sage,
                      backgroundColor: AppColors.border,
                    ),
                    const SizedBox(height: 16),
                    Text('Quick actions', style: label),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        for (final (i, (icon, text, kind, name)) in const [
                          (
                            LucideIcons.music,
                            'Play her song',
                            MemoryKind.song,
                            'song',
                          ),
                          (
                            LucideIcons.camera,
                            'Show a photo',
                            MemoryKind.photo,
                            'photo',
                          ),
                          (
                            LucideIcons.mic,
                            'Voice note',
                            MemoryKind.voice,
                            'voice note',
                          ),
                        ].indexed) ...[
                          if (i > 0) const SizedBox(width: 12),
                          Expanded(
                            child: AppCard(
                              radius: 16,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              onTap: () => _show(kind, name),
                              child: Column(
                                children: [
                                  Icon(icon, color: AppColors.forest),
                                  const SizedBox(height: 6),
                                  Text(
                                    text,
                                    textAlign: TextAlign.center,
                                    style: AppText.body(size: 14),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('How is Mom feeling?', style: label),
                    const SizedBox(height: 8),
                    FeelingPicker(
                      selected: _feeling,
                      onChanged: (f) => setState(() => _feeling = f),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _feeling.advice,
                      textAlign: TextAlign.center,
                      style: AppText.body(size: 14),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton.icon(
                  onPressed: _stop,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: AppColors.white,
                    minimumSize: const Size.fromHeight(58),
                  ),
                  icon: const Icon(Icons.stop_rounded),
                  label: Text(
                    'Stop session',
                    style: AppText.body(
                      weight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
