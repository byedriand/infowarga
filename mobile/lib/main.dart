import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'services/api_service.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  await api.muatToken();
  runApp(const InfoWargaApp());
}

class InfoWargaApp extends StatelessWidget {
  const InfoWargaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dasar = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1D4ED8)),
      useMaterial3: true,
    );
    return MaterialApp(
      title: 'Info Warga',
      debugShowCheckedModeBanner: false,
      theme: dasar.copyWith(
        textTheme: GoogleFonts.plusJakartaSansTextTheme(dasar.textTheme),
      ),
      home: api.sudahLogin ? const MainShell() : const LoginScreen(),
    );
  }
}
