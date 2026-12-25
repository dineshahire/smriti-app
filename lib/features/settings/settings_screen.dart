import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/sheets.dart';
import '../../data/app_store.dart';

class SettingsScreen extends StatefulWidget {
  // ignore: prefer_const_constructors_in_immutables
  SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _name = TextEditingController(text: store.userName);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(current: 3),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Settings', style: AppText.heading(24)),
            const SizedBox(height: 16),
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Your name',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                if (value.trim().isEmpty) return;
                store.setUserName(value.trim());
                showMessage(context, 'Name saved.');
              },
            ),
            const SizedBox(height: 16),
            SheetTile(
              icon: LucideIcons.rotateCcw,
              title: 'Restore sample data',
              subtitle: 'Removes your rooms and brings back the examples',
              onTap: () {
                store.reset();
                showMessage(context, 'Sample data is back.');
              },
            ),
            SheetTile(
              icon: LucideIcons.eraser,
              title: 'Start fresh',
              subtitle: 'Removes everything, like a first visit to the app',
              onTap: () {
                store.reset(empty: true);
                showMessage(context, 'Everything is cleared.');
              },
            ),
          ],
        ),
      ),
    );
  }
}
