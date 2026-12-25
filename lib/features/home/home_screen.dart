import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/fade_in.dart';
import '../../data/app_store.dart';
import 'widgets/empty_home.dart';
import 'widgets/home_header.dart';
import 'widgets/populated_home.dart';

class HomeScreen extends StatelessWidget {
  // Not const, so it redraws when the saved data changes.
  // ignore: prefer_const_constructors_in_immutables
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final empty = store.rooms.isEmpty;
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: const BottomNav(current: 0),
      body: Builder(
        builder: (context) {
          final padding = MediaQuery.paddingOf(context);
          final list = ListView(
            padding: EdgeInsets.fromLTRB(
              16,
              padding.top + 24,
              16,
              padding.bottom + 16,
            ),
            children: [
              FadeIn(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HomeHeader(
                      message: empty
                          ? 'Let’s build a place Mom will love to visit.'
                          : 'Ready to visit memories with Mom?',
                    ),
                    const SizedBox(height: 22),
                    if (empty) const EmptyHome() else PopulatedHome(),
                  ],
                ),
              ),
            ],
          );
          return Stack(
            children: [
              list,
              // Keeps scrolled content from showing behind the status bar
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: padding.top,
                child: const ColoredBox(color: AppColors.cream),
              ),
            ],
          );
        },
      ),
    );
  }
}
