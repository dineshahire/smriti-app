import 'package:material_ui/material_ui.dart';

import '../../../data/models/home_data.dart';
import 'family_section.dart';
import 'ideas_section.dart';
import 'rooms_section.dart';
import 'support_card.dart';
import 'today_visit_card.dart';
import 'visit_summary.dart';
import 'week_card.dart';

class PopulatedHome extends StatelessWidget {
  const PopulatedHome({super.key, required this.data});

  final HomeData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const TodayVisitCard(),
        const SizedBox(height: 24),
        const VisitSummary(),
        const SizedBox(height: 24),
        RoomsSection(rooms: data.rooms),
        const SizedBox(height: 24),
        const WeekCard(),
        const SizedBox(height: 24),
        const IdeasSection(),
        const SizedBox(height: 24),
        FamilySection(memories: data.familyMemories),
        const SizedBox(height: 24),
        const SupportCard(),
      ],
    );
  }
}
