import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uts_teori_mobile/pages/planner_page.dart';
import 'package:uts_teori_mobile/providers/planner_provider.dart';

import 'models/meal_model.dart';
import 'models/cocktail_model.dart';

// PAGES
import 'pages/onboarding_page.dart';
import 'pages/home_page.dart';
import 'pages/daftar_menu_page.dart';
import 'pages/detail_menu_page.dart';
import 'pages/daftar_minuman_page.dart';
import 'pages/detail_minuman_page.dart';
import 'pages/favorite_page.dart';
import 'pages/planner_page.dart';

// ROUTES
import 'utils/app_routes.dart';

// PROVIDER (baru)
import 'providers/favorite_provider.dart';

void main() {
  runApp(
    MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => FavoriteProvider()),
    ChangeNotifierProvider(create: (_) => PlannerProvider()),  // << WAJIB
  ],
  child: const MenuApp(),
)

  );
}

class MenuApp extends StatelessWidget {
  const MenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rekomendasi Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.lightBlue[50],
        appBarTheme: const AppBarTheme(backgroundColor: Colors.orangeAccent),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.onboarding,
      routes: {
        // Onboarding
        AppRoutes.onboarding: (context) => const OnboardingPage(),

        // Home
        AppRoutes.home: (context) => const HomePage(),

        // =======================
        // ROUTE MAKANAN
        // =======================
        AppRoutes.mealList: (context) {
          final category = ModalRoute.of(context)!.settings.arguments as String;
          return DaftarMenuPage(category: category);
        },

        AppRoutes.mealDetail: (context) {
          final mealId = ModalRoute.of(context)!.settings.arguments as String;
          return DetailMenuPage(mealId: mealId);
        },

        // =======================
        // ROUTE MINUMAN
        // =======================
        AppRoutes.drinkList: (context) {
          final cat = ModalRoute.of(context)!.settings.arguments as String;
          return DaftarMinumanPage(category: cat);
        },

        AppRoutes.drinkDetail: (context) {
          final drinkId = ModalRoute.of(context)!.settings.arguments as String;
          return DetailMinumanPage(id: drinkId);
        },

        // =======================
        // ROUTE TAMBAHAN
        // =======================
        AppRoutes.plannerPage: (context) => const PlannerPage(),
        AppRoutes.favoritePage: (context) => const FavoritePage(),

      },
    );
  }
}
