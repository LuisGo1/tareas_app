import 'package:go_router/go_router.dart';
import '../pages/home_page.dart';
import '../pages/detail_page.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/detail/:task',
      builder: (context, state) {
        final task = state.pathParameters['task']!;

        return DetailPage(task: task);
      },
    ),
  ],
);