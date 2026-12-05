import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'services/catApiService.dart';
import 'repositories/catRepository.dart';
import 'storage/favoritesStore.dart';
import 'viewModels/catListVM.dart';
import 'viewModels/favoritesVM.dart';
import 'views/homeNavView.dart';

void main() => runApp(const CatBreedApp());

class CatBreedApp extends StatelessWidget {
  const CatBreedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<http.Client>(create: (_) => http.Client()),
        Provider<CatApiService>(
          create: (c) => CatApiService(c.read<http.Client>()),
        ),
        ProxyProvider<CatApiService, CatRepository>(
          update: (_, api, __) => CatApiRepository(api),
        ),
        ChangeNotifierProvider<CatListVM>(
          create: (c) => CatListVM(c.read<CatRepository>()),
        ),
        Provider<FavoritesStore>(create: (_) => FavoritesStore()),
        ChangeNotifierProvider<FavoritesVM>(
          create: (c) => FavoritesVM(c.read<FavoritesStore>()),
        ),
      ],
      child: MaterialApp(
        title: 'Purrfect Match',
        theme: buildCatTheme(),
        home: const HomeNavView(),
      ),
    );
  }
  ThemeData buildCatTheme() {
  const seed = Color(0xFFB84A00); // dark orange, about 5:1 contrast with white
  const cream = Color(0xFFFFF3E0);
  const brown = Color(0xFF4E2A00);

  final scheme = ColorScheme.fromSeed(seedColor: seed).copyWith(
    primary: seed,
    onPrimary: Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: cream,
    appBarTheme: const AppBarTheme(
      backgroundColor: seed,
      foregroundColor: Colors.white,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.5,
        color: Colors.white,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFFFFE0B2),
      indicatorColor: seed,
      labelTextStyle: const WidgetStatePropertyAll(
        TextStyle(fontWeight: FontWeight.w600, color: brown),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected) ? Colors.white : brown,
        ),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: const Color(0xFFFFE0B2),
      labelStyle: const TextStyle(color: brown),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: seed,
      linearTrackColor: Color(0xFFFFCC80),
    ),
  );
}
}