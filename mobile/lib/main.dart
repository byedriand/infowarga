import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'services/api_service.dart';
import 'screens/main_shell.dart';
import 'screens/welcome_screen.dart';
import 'tema.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  await api.muatToken();
  // Ikon status bar putih di atas latar biru pekat.
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  ));
  runApp(const InfoWargaApp());
}

class InfoWargaApp extends StatelessWidget {
  const InfoWargaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dasar = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: kBiru),
      useMaterial3: true,
      scaffoldBackgroundColor: kLatar,
    );
    return MaterialApp(
      title: 'Info Warga',
      debugShowCheckedModeBanner: false,
      theme: dasar.copyWith(
        // Transisi halaman geser halus ala aplikasi modern.
        pageTransitionsTheme: PageTransitionsTheme(builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        }),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(dasar.textTheme),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
          labelStyle: const TextStyle(color: kAbu, fontSize: 14),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: kGaris),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: kGaris),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: kBiru, width: 1.6),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFDBEAFE),
          height: 68,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final aktif = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 11,
              fontWeight: aktif ? FontWeight.w800 : FontWeight.w500,
              color: aktif ? kBiru : kAbu,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final aktif = states.contains(WidgetState.selected);
            return IconThemeData(color: aktif ? kBiru : kAbu, size: 24);
          }),
        ),
      ),
      home: api.sudahLogin ? const MainShell() : const WelcomeScreen(),
    );
  }
}
