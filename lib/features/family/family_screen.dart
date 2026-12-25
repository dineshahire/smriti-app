import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_text.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../data/app_store.dart';
import '../home/widgets/family_section.dart';

class FamilyScreen extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  FamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(current: 2),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('From the family', style: AppText.heading(24)),
            const SizedBox(height: 16),
            if (store.inbox.isEmpty)
              Text('You’re all caught up.', style: AppText.body())
            else
              FamilySection(memories: store.inbox, header: false),
          ],
        ),
      ),
    );
  }
}
