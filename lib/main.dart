import 'package:flutter/material.dart';
import 'models/place_model.dart';
import 'pages/onboarding_page.dart';
import 'pages/home_page.dart';
import 'pages/daftar_wisata_page.dart';
import 'pages/detail_wisata_page.dart';
import 'pages/ticket_page.dart';
import 'pages/transportasi_page.dart';
import 'pages/rencana_page.dart';
import 'utils/app_routes.dart';

void main() {
  runApp(const WisataApp());
}

class WisataApp extends StatelessWidget {
  const WisataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wisata Indonesia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.lightBlue[50],
        appBarTheme: const AppBarTheme(backgroundColor: Colors.orangeAccent),
      ),
      initialRoute: AppRoutes.onboarding,
      routes: {
        AppRoutes.onboarding: (context) => const OnboardingPage(),
        AppRoutes.home: (context) => const HomePage(),
        AppRoutes.placeList: (context) {
          final cat = ModalRoute.of(context)!.settings.arguments as String;
          return DaftarWisataPage(category: cat);
        },
        AppRoutes.placeDetail: (context) {
          final place = ModalRoute.of(context)!.settings.arguments as Place;
          return DetailWisataPage(place: place);
        },
        AppRoutes.ticketPage: (context) => const TicketPage(),
        AppRoutes.transportPage: (context) => const TransportasiPage(),
        AppRoutes.rencanaPage: (context) => const RencanaPage(),

      },
    );
  }
}
