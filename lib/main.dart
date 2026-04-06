import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/character.provider.dart';
import 'services/cache.service.dart';
import 'pages/home.page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CharacterProvider()..init(),
      child: MaterialApp(
        title: 'Rick and Morty',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.black,
          colorScheme: ColorScheme.dark(primary: const Color(0xFF00B5CC)),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
