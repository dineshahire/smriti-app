import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/sheets.dart';
import '../../data/app_store.dart';
import '../../data/models/home_data.dart';
import 'room_draft.dart';
import 'steps/details_step.dart';
import 'steps/photos_step.dart';
import 'steps/ready_step.dart';
import 'steps/scan_step.dart';
import 'steps/template_step.dart';

enum _Step { details, capture, ready }

/// The three-step "Create Room" journey. It keeps the draft while moving
/// between steps, so going back never loses what was typed.
class CreateRoomScreen extends StatefulWidget {
  const CreateRoomScreen({super.key});

  @override
  State<CreateRoomScreen> createState() => _CreateRoomScreenState();
}

class _CreateRoomScreenState extends State<CreateRoomScreen> {
  final _draft = RoomDraft();
  _Step _step = _Step.details;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final saved = store.draft;
    if (saved != null) _draft.restore(saved);
  }

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _show(_Step step) {
    FocusScope.of(context).unfocus();
    setState(() => _step = step);
  }

  void _leave([String? message]) {
    if (message != null) showMessage(context, message);
    context.canPop() ? context.pop() : context.go('/');
  }

  /// Keeps the pictures somewhere safe before anything refers to them.
  Future<void> _keepPhotos() async {
    _draft.scanned = [
      for (final p in _draft.scanned) await store.keepImage(p),
    ];
    _draft.picked = [for (final p in _draft.picked) await store.keepImage(p)];
  }

  Future<void> _saveForLater() async {
    await _keepPhotos();
    if (!mounted) return;
    store.saveDraft(_draft.toJson());
    _leave('Saved. You can finish this later.');
  }

  Future<void> _create({required bool addNow}) async {
    if (_saving) return;
    if (_draft.photos.isEmpty) {
      showMessage(context, 'Add at least one picture of the room first.');
      _show(_Step.capture);
      return;
    }
    _saving = true;
    try {
      await _keepPhotos();
      if (!mounted) return;
      final room = MemoryRoom(
        id: AppStore.newId(),
        name: _draft.displayName,
        year: _draft.displayYear,
        builtFrom: _draft.method.label,
        cover: _draft.photos.first,
        photos: _draft.photos,
      );
      store.addRoom(room);
      showMessage(context, '${room.name} is created.');
      final router = GoRouter.of(context);
      router.go('/');
      if (addNow) router.push('/room/${room.id}');
    } catch (error) {
      _saving = false;
      if (mounted) showMessage(context, 'Could not save. Please try again.');
    }
  }

  void _back() {
    switch (_step) {
      case _Step.details:
        _leave();
      case _Step.capture:
        _show(_Step.details);
      case _Step.ready:
        _show(_Step.capture);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (
      Widget body,
      String primary,
      VoidCallback onPrimary,
      String link,
      VoidCallback onLink,
    ) = switch (_step) {
      _Step.details => (
        DetailsStep(draft: _draft, onChanged: _refresh),
        'Continue',
        () => _show(_Step.capture),
        'Save and finish later',
        _saveForLater,
      ),
      _Step.capture => switch (_draft.method) {
        BuildMethod.scan => (
          ScanStep(draft: _draft, onChanged: _refresh),
          'Done scanning',
          () {
            if (_draft.scanned.isEmpty) {
              showMessage(context, 'Wait for the first picture.');
            } else {
              _show(_Step.ready);
            }
          },
          'Skip, upload photos instead',
          () {
            _draft.method = BuildMethod.photos;
            _refresh();
          },
        ),
        BuildMethod.photos => (
          PhotosStep(draft: _draft, onChanged: _refresh),
          _draft.picked.isEmpty ? 'Choose photos' : 'Continue',
          () {
            if (_draft.picked.isEmpty) {
              PhotosStep.pick(context, _draft, _refresh);
            } else {
              _show(_Step.ready);
            }
          },
          'Use a template instead',
          () {
            _draft.method = BuildMethod.template;
            _refresh();
          },
        ),
        BuildMethod.template => (
          TemplateStep(draft: _draft, onChanged: _refresh),
          'Use this template',
          () => _show(_Step.ready),
          'Scan my own room instead',
          () {
            _draft.method = BuildMethod.scan;
            _refresh();
          },
        ),
      },
      _Step.ready => (
        ReadyStep(draft: _draft, onEdit: () => _show(_Step.details)),
        'Create room',
        () => _create(addNow: true),
        'Add memories later',
        () => _create(addNow: false),
      ),
    };

    return PopScope(
      canPop: _step == _Step.details,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: AppColors.cream,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 0),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Back',
                      onPressed: _back,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.white,
                        fixedSize: const Size(48, 48),
                        side: const BorderSide(color: AppColors.border),
                      ),
                      icon: const Icon(
                        LucideIcons.arrowLeft,
                        size: 20,
                        color: AppColors.text,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: _leave,
                      style: TextButton.styleFrom(
                        minimumSize: const Size(48, 48),
                      ),
                      child: Text(
                        'Cancel',
                        style: AppText.body(
                          weight: FontWeight.w600,
                          color: AppColors.forest,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: _Progress(current: _step.index + 1),
              ),
              Expanded(
                child: SingleChildScrollView(
                  key: ValueKey((_step, _draft.method)),
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                  child: body,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: Column(
                  children: [
                    PrimaryButton(
                      label: primary,
                      onPressed: onPrimary,
                      color: AppColors.forest,
                    ),
                    TextButton(
                      onPressed: onLink,
                      style: TextButton.styleFrom(
                        minimumSize: const Size(48, 48),
                      ),
                      child: Text(
                        link,
                        style: AppText.body(
                          weight: FontWeight.w600,
                          color: AppColors.forest,
                        ).copyWith(decoration: TextDecoration.underline),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 0; i < 3; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: i < current ? AppColors.forest : AppColors.border,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Step $current of 3',
          style: AppText.body(color: AppColors.softText),
        ),
      ],
    );
  }
}
