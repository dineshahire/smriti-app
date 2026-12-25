import 'package:material_ui/material_ui.dart';

import '../../core/widgets/bottom_nav.dart';
import '../../core/widgets/fade_in.dart';
import '../../data/models/home_data.dart';
import 'widgets/empty_home.dart';
import 'widgets/home_header.dart';
import 'widgets/populated_home.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.data});

  final HomeData data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: const BottomNav(),
      body: Builder(
        builder: (context) {
          final padding = MediaQuery.paddingOf(context);
          return ListView(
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
                      message: data.isEmpty
                          ? 'Let’s build a place Mom will love to visit.'
                          : 'Ready to visit memories with Mom?',
                    ),
                    const SizedBox(height: 22),
                    if (data.isEmpty)
                      const EmptyHome()
                    else
                      PopulatedHome(data: data),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
