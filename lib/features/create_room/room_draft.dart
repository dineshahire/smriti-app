import 'package:material_ui/material_ui.dart';

enum BuildMethod {
  scan('Phone scan'),
  photos('Your photos'),
  template('A template');

  const BuildMethod(this.label);

  final String label;
}

const roomTemplates = [
  ('Kitchen', 'assets/images/kitchen_photo.png'),
  ('Living room', 'assets/images/empty_door.png'),
  ('Garden', 'assets/images/garden.png'),
];

/// What the caregiver has entered so far in "Create Room".
class RoomDraft {
  static const nameHint = 'Old Kitchen, Malad';
  static const yearHint = '1995';

  final name = TextEditingController();
  final year = TextEditingController();
  BuildMethod method = BuildMethod.scan;
  List<String> scanned = [];
  List<String> picked = [];
  String template = roomTemplates.first.$2;

  String get displayName =>
      name.text.trim().isEmpty ? 'Mom’s room' : name.text.trim();

  String get displayYear =>
      year.text.trim().isEmpty ? 'Not sure' : year.text.trim();

  List<String> get photos => switch (method) {
    BuildMethod.scan => scanned,
    BuildMethod.photos => picked,
    BuildMethod.template => [template],
  };

  Map<String, dynamic> toJson() => {
    'name': name.text,
    'year': year.text,
    'method': method.name,
    'scanned': scanned,
    'picked': picked,
    'template': template,
  };

  void restore(Map<String, dynamic> json) {
    name.text = json['name'] as String;
    year.text = json['year'] as String;
    method = BuildMethod.values.byName(json['method'] as String);
    scanned = List<String>.from(json['scanned'] as List);
    picked = List<String>.from(json['picked'] as List);
    template = json['template'] as String;
  }

  void dispose() {
    name.dispose();
    year.dispose();
  }
}
