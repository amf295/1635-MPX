import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'services/catApiService.dart';
import 'repositories/catRepository.dart';
import 'storage/favoritesStore.dart';
import 'viewModels/catListVM.dart';
import 'viewModels/favoritesVM.dart';
import 'views/homeShellView.dart';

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
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepOrange),
        home: const HomeShellView(),
      ),
    );
  }
}