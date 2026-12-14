<<<<<<< HEAD
import 'package:material_ui/material_ui.dart';

import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/about_screen.dart';

void main() {
  runApp(const RecipeExplorerApp());
}

class RecipeExplorerApp extends StatelessWidget {
  const RecipeExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FlavorHub',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
      routes: {
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const SearchScreen(),
    const FavoritesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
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
=======
import 'package:flutter/material.dart';
import 'models/meal.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'services/meal_api.dart';
import 'services/favorites_storage.dart';

void main()=>runApp(const RecipeExplorerApp());
class RecipeExplorerApp extends StatelessWidget{const RecipeExplorerApp({super.key});@override Widget build(BuildContext context)=>MaterialApp(title:'Recipe Explorer',debugShowCheckedModeBanner:false,theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xFFB84A2B)),scaffoldBackgroundColor:const Color(0xFFFFFBF7),appBarTheme:const AppBarTheme(backgroundColor:Color(0xFFFFFBF7),centerTitle:false)),home:const AppShell());}
class AppShell extends StatefulWidget{const AppShell({super.key});@override State<AppShell> createState()=>_AppShellState();}
class _AppShellState extends State<AppShell>{final api=MealApi();final storage=FavoritesStorage();Set<String> favorites={};bool ready=false;int tab=0;@override void initState(){super.initState();load();}Future<void> load()async{final ids=await storage.load();if(mounted)setState((){favorites=ids;ready=true;});}Future<void> toggle(Meal m)async{final next={...favorites};if(!next.add(m.id))next.remove(m.id);setState(()=>favorites=next);await storage.save(next);}@override void dispose(){api.dispose();super.dispose();}
@override Widget build(BuildContext context){if(!ready)return const Scaffold(body:Center(child:CircularProgressIndicator()));final pages=[HomeScreen(api:api,favorites:favorites,toggle:toggle),SearchScreen(api:api,favorites:favorites,toggle:toggle),FavoritesScreen(api:api,favorites:favorites,toggle:toggle)];return Scaffold(body:IndexedStack(index:tab,children:pages),bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:const[NavigationDestination(icon:Icon(Icons.home_outlined),selectedIcon:Icon(Icons.home),label:'Home'),NavigationDestination(icon:Icon(Icons.search),label:'Search'),NavigationDestination(icon:Icon(Icons.favorite_border),selectedIcon:Icon(Icons.favorite),label:'Favorites') ]));}}
>>>>>>> origin/main
