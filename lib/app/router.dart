import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/app_store.dart';
import '../features/create_room/create_room_screen.dart';
import '../features/family/family_screen.dart';
import '../features/home/home_screen.dart';
import '../features/rooms/room_screen.dart';
import '../features/rooms/rooms_screen.dart';
import '../features/settings/settings_screen.dart';

/// Rebuilds a page whenever the saved data changes.
Widget _live(WidgetBuilder builder) => ListenableBuilder(
  listenable: store,
  builder: (context, _) => builder(context),
);

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, _) => _live((_) => HomeScreen())),
    GoRoute(path: '/rooms', builder: (_, _) => _live((_) => RoomsScreen())),
    GoRoute(path: '/family', builder: (_, _) => _live((_) => FamilyScreen())),
    GoRoute(
      path: '/settings',
      builder: (_, _) => _live((_) => SettingsScreen()),
    ),
    GoRoute(
      path: '/room/:id',
      builder: (_, state) =>
          _live((_) => RoomScreen(id: state.pathParameters['id']!)),
    ),
    GoRoute(
      path: '/create-room',
      builder: (_, _) => const CreateRoomScreen(),
    ),
  ],
);
