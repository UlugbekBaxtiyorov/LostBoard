import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/lost_items_screen.dart';
import 'screens/post_item_screen.dart';
import 'screens/item_detail_screen.dart';
import 'screens/map_screen.dart';
import 'providers/item_provider.dart';

void main() {
  runApp(const LostBoardApp());
}

class LostBoardApp extends StatelessWidget {
  const LostBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ItemProvider()),
      ],
      child: MaterialApp.router(
        title: 'LostBoard',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        routerConfig: _router,
      ),
    );
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/lost-items',
      builder: (context, state) => const LostItemsScreen(),
    ),
    GoRoute(
      path: '/post-item',
      builder: (context, state) => const PostItemScreen(),
    ),
    GoRoute(
      path: '/item-detail/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return ItemDetailScreen(itemId: id);
      },
    ),
    GoRoute(
      path: '/map',
      builder: (context, state) => const MapScreen(),
    ),
  ],
);

