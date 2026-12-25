import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/app_store.dart';
import 'family_section.dart';
import 'ideas_section.dart';
import 'rooms_section.dart';
import 'support_card.dart';
import 'today_visit_card.dart';
import 'visit_summary.dart';
import 'week_card.dart';

class PopulatedHome extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  PopulatedHome({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[
      TodayVisitCard(),
      VisitSummary(),
      RoomsSection(rooms: store.rooms),
      WeekCard(),
      const IdeasSection(),
      if (store.inbox.isNotEmpty) FamilySection(memories: store.inbox),
      const SupportCard(),
    ];
    // Sections rise in one after another, unless reduced motion is on.
    final still = MediaQuery.disableAnimationsOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, section) in sections.indexed) ...[
          if (i > 0) const SizedBox(height: 28),
          if (still)
            section
          else
            section
                .animate(delay: (70 * i).ms)
                .fadeIn(duration: 450.ms, curve: Curves.easeOut)
                .slideY(begin: 0.05, end: 0, curve: Curves.easeOutCubic),
        ],
      ],
    );
  }
}
