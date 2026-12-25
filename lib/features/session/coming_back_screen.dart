import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/primary_button.dart';
import '../../data/app_store.dart';
import '../../data/models/home_data.dart';
import 'feeling_picker.dart';

class ComingBackScreen extends StatefulWidget {
  const ComingBackScreen({
    super.key,
    required this.roomId,
    required this.minutes,
    required this.feeling,
    required this.shown,
  });

  final String roomId;
  final int minutes;
  final Feeling feeling;
  final List<String> shown;

  @override
  State<ComingBackScreen> createState() => _ComingBackScreenState();
}

class _ComingBackScreenState extends State<ComingBackScreen> {
  late Feeling _feeling = widget.feeling;
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _finish({required bool save}) {
    if (save) {
      store.addVisit(
        Visit(
          roomId: widget.roomId,
          date: DateTime.now(),
          minutes: widget.minutes,
          feeling: _feeling.label,
          note: _note.text.trim(),
        ),
      );
    }
    final router = GoRouter.of(context);
    // Close the session screens first, then return Home.
    Navigator.of(context).popUntil((route) => route.settings is Page);
    router.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final room = store.room(widget.roomId);
    final label = AppText.body(weight: FontWeight.w600);
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 16),
              const Center(
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.mist,
                  child: Icon(LucideIcons.circleCheck, color: AppColors.sage),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Welcome back, Mom',
                textAlign: TextAlign.center,
                style: AppText.heading(24),
              ),
              Text(
                'Help her settle. Stay close for a few minutes.',
                textAlign: TextAlign.center,
                style: AppText.body(color: AppColors.softText),
              ),
              const SizedBox(height: 16),
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(room?.name ?? 'Visit', style: label),
                    const SizedBox(height: 6),
                    Text('${widget.minutes} min', style: AppText.body()),
                    if (widget.shown.isNotEmpty)
                      Text(
                        'Shared: ${widget.shown.join(', ')}',
                        style: AppText.body(),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('How did it go?', style: label),
              const SizedBox(height: 8),
              FeelingPicker(
                selected: _feeling,
                onChanged: (f) => setState(() => _feeling = f),
              ),
              const SizedBox(height: 16),
              Text('Add a note (optional)', style: label),
              const SizedBox(height: 8),
              TextField(
                controller: _note,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'She smiled at the old radio…',
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Save and finish',
                color: AppColors.forest,
                onPressed: () => _finish(save: true),
              ),
              TextButton(
                onPressed: () => _finish(save: false),
                child: const Text('Skip'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
