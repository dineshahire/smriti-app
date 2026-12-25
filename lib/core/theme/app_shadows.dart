import 'package:material_ui/material_ui.dart';

/// Soft, warm shadows. Two layers: a wide glow and a tight edge.
abstract final class AppShadows {
  static const card = [
    BoxShadow(color: Color(0x142F4F3E), blurRadius: 24, offset: Offset(0, 10)),
    BoxShadow(color: Color(0x0A2B2A28), blurRadius: 4, offset: Offset(0, 1)),
  ];

  static const raised = [
    BoxShadow(color: Color(0x332F4F3E), blurRadius: 28, offset: Offset(0, 14)),
  ];
}
