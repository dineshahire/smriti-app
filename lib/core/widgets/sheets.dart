import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/app_store.dart';
import '../../data/models/home_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'primary_button.dart';
import 'room_image.dart';

IconData memoryIcon(MemoryKind kind) => switch (kind) {
  MemoryKind.photo => LucideIcons.image,
  MemoryKind.note => LucideIcons.notebookPen,
  MemoryKind.song => LucideIcons.music,
  MemoryKind.voice => LucideIcons.mic,
};

void showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

Future<T?> showAppSheet<T>(
  BuildContext context, {
  required String title,
  required List<Widget> Function(BuildContext) children,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: AppColors.cream,
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: AppText.heading(20)),
              const SizedBox(height: 12),
              ...children(context),
            ],
          ),
        ),
      ),
    ),
  );
}

class SheetTile extends StatelessWidget {
  const SheetTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        tileColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Icon(icon, color: AppColors.forest),
        title: Text(title, style: AppText.body(weight: FontWeight.w600)),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle!,
                style: AppText.body(size: 14, color: AppColors.softText),
              ),
      ),
    );
  }
}

/// Returns the room to use, asking only when there is more than one.
Future<String?> pickRoom(BuildContext context) async {
  if (store.rooms.isEmpty) {
    showMessage(context, 'Create a room first.');
    return null;
  }
  if (store.rooms.length == 1) return store.rooms.first.id;
  return showAppSheet<String>(
    context,
    title: 'Which room?',
    children: (sheet) => [
      for (final room in store.rooms)
        SheetTile(
          icon: LucideIcons.doorOpen,
          title: room.name,
          onTap: () => Navigator.pop(sheet, room.id),
        ),
    ],
  );
}

/// Add a photo or a written note to a room.
Future<void> addMemory(
  BuildContext context, {
  String? roomId,
  String? suggestion,
}) async {
  final id = roomId ?? await pickRoom(context);
  if (id == null || !context.mounted) return;

  final choice = await showAppSheet<String>(
    context,
    title: suggestion ?? 'Add a memory',
    children: (sheet) => [
      SheetTile(
        icon: LucideIcons.camera,
        title: 'Take a photo',
        onTap: () => Navigator.pop(sheet, 'camera'),
      ),
      SheetTile(
        icon: LucideIcons.images,
        title: 'Choose a photo',
        onTap: () => Navigator.pop(sheet, 'gallery'),
      ),
      SheetTile(
        icon: LucideIcons.notebookPen,
        title: 'Write a note',
        subtitle: 'A song, a smell, a story',
        onTap: () => Navigator.pop(sheet, 'note'),
      ),
    ],
  );
  if (choice == null || !context.mounted) return;

  String? image;
  if (choice != 'note') {
    try {
      final picked = await ImagePicker().pickImage(
        source: choice == 'camera' ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 1600,
      );
      if (picked == null) return;
      image = await store.keepImage(picked.path);
    } catch (error) {
      if (context.mounted) showMessage(context, 'Could not get that photo.');
      return;
    }
  }
  if (!context.mounted) return;

  final text = await showAppSheet<String>(
    context,
    title: image == null ? 'Write the memory' : 'Say something about it',
    children: (_) => [_NoteForm(image: image, hint: suggestion)],
  );
  if (text == null || !context.mounted) return;

  store.addMemory(
    id,
    Memory(
      id: AppStore.newId(),
      kind: image == null ? MemoryKind.note : MemoryKind.photo,
      text: text.isEmpty ? (suggestion ?? 'A photo') : text,
      image: image,
    ),
  );
  showMessage(context, 'Memory added to ${store.room(id)?.name}.');
}

class _NoteForm extends StatefulWidget {
  const _NoteForm({this.image, this.hint});

  final String? image;
  final String? hint;

  @override
  State<_NoteForm> createState() => _NoteFormState();
}

class _NoteFormState extends State<_NoteForm> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canSave = widget.image != null || _text.text.trim().isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.image != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: RoomImage(widget.image!, height: 180),
          ),
          const SizedBox(height: 12),
        ],
        TextField(
          controller: _text,
          autofocus: widget.image == null,
          maxLines: 2,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: widget.hint ?? 'What should Mom remember?',
            filled: true,
            fillColor: AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          label: 'Save memory',
          color: canSave ? AppColors.forest : AppColors.softText,
          onPressed: () {
            if (canSave) Navigator.pop(context, _text.text.trim());
          },
        ),
      ],
    );
  }
}

/// Add a relative's memory to a room, or set it aside.
Future<void> reviewFamily(BuildContext context, FamilyMemory item) async {
  final choice = await showAppSheet<String>(
    context,
    title: 'From ${item.from}',
    children: (sheet) => [
      SheetTile(
        icon: memoryIcon(item.kind),
        title: item.detail,
        subtitle: item.when,
      ),
      PrimaryButton(
        label: 'Add to a room',
        color: AppColors.forest,
        onPressed: () => Navigator.pop(sheet, 'add'),
      ),
      TextButton(
        onPressed: () => Navigator.pop(sheet, 'dismiss'),
        child: const Text('Not now, remove it'),
      ),
    ],
  );
  if (!context.mounted || choice == null) return;
  if (choice == 'dismiss') {
    store.dismissFamily(item.id);
    return;
  }
  final roomId = await pickRoom(context);
  if (roomId == null || !context.mounted) return;
  store.acceptFamily(item, roomId);
  showMessage(context, 'Added to ${store.room(roomId)?.name}.');
}

void showNotifications(BuildContext context) {
  showAppSheet<void>(
    context,
    title: 'Notifications',
    children: (sheet) => [
      if (store.inbox.isEmpty)
        Text('You’re all caught up.', style: AppText.body()),
      for (final item in store.inbox)
        SheetTile(
          icon: memoryIcon(item.kind),
          title: '${item.from} sent a memory',
          subtitle: '${item.detail} · ${item.when}',
          onTap: () {
            Navigator.pop(sheet);
            reviewFamily(context, item);
          },
        ),
    ],
  );
}

void showCareTips(BuildContext context) {
  showAppSheet<void>(
    context,
    title: 'Caregiver tips',
    children: (_) => const [
      SheetTile(
        icon: LucideIcons.clock,
        title: 'Choose a calm time',
        subtitle: 'Late afternoon visits often go gently.',
      ),
      SheetTile(
        icon: LucideIcons.messageCircle,
        title: 'Follow her lead',
        subtitle: 'No need to correct her memories. Just listen.',
      ),
      SheetTile(
        icon: LucideIcons.heart,
        title: 'Stop whenever it helps',
        subtitle: 'A short, happy visit is a good visit.',
      ),
    ],
  );
}
