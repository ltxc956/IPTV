import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'api_provider.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import 'category_screen.dart';
import 'content_list_screen.dart';
import 'settings_screen.dart';
import 'video_player_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter _router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
            routes: [
              GoRoute(
                  path: 'category/:mediaType',
                  builder: (context, state) {
                    final mediaType = state.pathParameters['mediaType']!;
                    return CategoryScreen(
                      mediaType: mediaType,
                    );
                  },
                  routes: [
                    GoRoute(
                      path: 'content/:categoryId',
                      builder: (context, state) {
                        final mediaType = state.pathParameters['mediaType']!;
                        final categoryId = state.pathParameters['categoryId']!;
                        return ContentListScreen(
                          mediaType: mediaType,
                          categoryId: categoryId,
                        );
                      },
                    ),
                  ]),
              GoRoute(
                path: 'player',
                builder: (context, state) {
                  final extra = state.extra as Map<String, dynamic>;
                  return VideoPlayerScreen(videoUrl: extra['videoUrl'] as String);
                },
              ),
            ]),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    );

    return ChangeNotifierProvider(
      create: (context) => ApiProvider(),
      child: MaterialApp.router(
        title: 'XTREME CODE App',
        theme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: const Color(0xFF121212),
            visualDensity: VisualDensity.adaptivePlatformDensity,
            textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme).apply(
                  bodyColor: Colors.white,
                  displayColor: Colors.white,
                ),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(),
              labelStyle: TextStyle(color: Colors.white),
            ),
            cardColor: const Color(0xFF1E1E1E),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1E1E1E),
              elevation: 0,
            )),
        routerConfig: _router,
      ),
    );
  }
}
