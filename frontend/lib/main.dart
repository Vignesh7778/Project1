import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/router.dart';

void main() {
  runApp(const ProviderScope(child: ForensiXApp()));
}

class ForensiXApp extends ConsumerWidget {
  const ForensiXApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'ForensiX AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00bcd4), // Cyber cyan
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: GoogleFonts.jetbrainsMono().fontFamily,
      ),
      routerConfig: router,
    );
  }
}
