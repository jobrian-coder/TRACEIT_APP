import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'providers/cart_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/orders_provider.dart';
import 'providers/user_provider.dart';
import 'screens/main_scaffold.dart';

void main() {
  runApp(const TraceItApp());
}

class TraceItApp extends StatelessWidget {
  const TraceItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'TraceIt',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          textTheme: GoogleFonts.outfitTextTheme(
            ThemeData.light().textTheme.copyWith(
              bodyLarge: GoogleFonts.inter(),
              bodyMedium: GoogleFonts.inter(),
              bodySmall: GoogleFonts.inter(),
            ),
          ),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF002C6C), // Deep navy blue (StubHub primary)
            primary: const Color(0xFF002C6C),
            secondary: const Color(0xFF4A154B), // StubHub purple accent
            surface: const Color(0xFFF8F9FA), // Off-white / light grey
            onSurfaceVariant: const Color(0xFF5E6573), // Subtle grey for body text
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF002C6C),
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: false,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF002C6C),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
          chipTheme: ChipThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        home: const MainScaffold(),
      ),
    );
  }
}
