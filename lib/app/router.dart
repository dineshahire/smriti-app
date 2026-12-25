import 'package:go_router/go_router.dart';

import '../data/repositories/home_repository.dart';
import '../features/home/home_screen.dart';

const _repository = MockHomeRepository();

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (_, _) => HomeScreen(data: _repository.populated()),
    ),
    GoRoute(
      path: '/empty',
      builder: (_, _) => HomeScreen(data: _repository.empty()),
    ),
  ],
);
