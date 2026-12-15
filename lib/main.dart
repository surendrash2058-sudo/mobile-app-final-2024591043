import 'package:flutter/material.dart';

import 'models/meal.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'services/meal_api.dart';
import 'services/favorites_storage.dart';

const Color appTeal = Color(0xFF00897B);
const Color appTealDark = Color(0xFF00695C);
const Color appTealLight = Color(0xFFB2DFDB);

void main() => runApp(const RecipeExplorerApp());

class RecipeExplorerApp extends StatelessWidget {
  const RecipeExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: appTeal,
          primary: appTeal,
          secondary: appTealDark,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFBF7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFFBF7),
          foregroundColor: appTealDark,
          centerTitle: false,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: appTealLight,
          iconTheme: WidgetStateProperty.all(
            const IconThemeData(color: appTeal),
          ),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            return TextStyle(
              color: states.contains(WidgetState.selected)
                  ? appTealDark
                  : appTeal,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
            );
          }),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: appTeal,
          foregroundColor: Colors.white,
        ),
      ),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final MealApi api = MealApi();
  final FavoritesStorage storage = FavoritesStorage();

  Set<String> favorites = {};
  bool ready = false;
  int tab = 0;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final ids = await storage.load();
    if (mounted) {
      setState(() {
        favorites = ids;
        ready = true;
      });
    }
  }

  Future<void> toggle(Meal meal) async {
    final next = {...favorites};
    if (!next.add(meal.id)) {
      next.remove(meal.id);
    }
    setState(() => favorites = next);
    await storage.save(next);
  }

  @override
  void dispose() {
    api.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!ready) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final pages = [
      HomeScreen(api: api, favorites: favorites, toggle: toggle),
      SearchScreen(api: api, favorites: favorites, toggle: toggle),
      FavoritesScreen(api: api, favorites: favorites, toggle: toggle),
    ];

    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
