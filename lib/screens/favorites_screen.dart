<<<<<<< HEAD
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final MealService mealService = MealService();
  final FavoriteService favoriteService = FavoriteService();

  List<Meal> favoriteMeals = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final favoriteIds = await favoriteService.getFavorites();

      final results = await Future.wait(
        favoriteIds.map((id) => mealService.getMealDetails(id)),
      );

      if (!mounted) return;

      setState(() {
        favoriteMeals = results.whereType<Meal>().toList();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not load favorite recipes.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: loadFavorites,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(errorMessage!),
                      ElevatedButton(
                        onPressed: loadFavorites,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : favoriteMeals.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 65,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No favorite recipes yet!',
                            style: TextStyle(fontSize: 18),
                          ),
                          Text('Save recipes to see them here.'),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: favoriteMeals.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.8,
                      ),
                      itemBuilder: (context, index) {
                        final meal = favoriteMeals[index];

                        return MealCard(
                          meal: meal,
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MealDetailScreen(
                                  mealId: meal.id,
                                ),
                              ),
                            );

                            loadFavorites();
                          },
                        );
                      },
                    ),
    );
  }
}
=======
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';
class FavoritesScreen extends StatefulWidget{final MealApi api;final Set<String> favorites;final Future<void> Function(Meal) toggle;const FavoritesScreen({super.key,required this.api,required this.favorites,required this.toggle});@override State<FavoritesScreen> createState()=>_FavoritesScreenState();}
class _FavoritesScreenState extends State<FavoritesScreen>{final Map<String,Meal> cache={};bool loading=false;String? error;@override void initState(){super.initState();load();}@override void didUpdateWidget(covariant FavoritesScreen old){super.didUpdateWidget(old);if(old.favorites.length!=widget.favorites.length||!old.favorites.containsAll(widget.favorites))load();}Future<void> load()async{setState((){loading=true;error=null;});try{for(final id in widget.favorites){if(!cache.containsKey(id)){final m=await widget.api.getMealDetails(id);if(m!=null)cache[id]=m;}}cache.removeWhere((id,m)=>!widget.favorites.contains(id));}catch(_){error='Unable to load favorites. Check your connection.';}if(mounted)setState(()=>loading=false);}void open(Meal m)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>MealDetailScreen(mealId:m.id,api:widget.api,favorite:true,onFavorite:()=>widget.toggle(m))));
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Your favorites'),actions:[IconButton(onPressed:load,icon:const Icon(Icons.refresh))]),body:widget.favorites.isEmpty?const Center(child:Text('No favorites yet. Save a recipe you love!')):loading&&cache.isEmpty?const Center(child:CircularProgressIndicator()):error!=null&&cache.isEmpty?Center(child:Column(mainAxisSize:MainAxisSize.min,children:[Text(error!),TextButton(onPressed:load,child:const Text('Retry'))])):GridView.builder(padding:const EdgeInsets.all(12),itemCount:cache.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:.88),itemBuilder:(c,i){final m=cache.values.elementAt(i);return MealCard(meal:m,onTap:()=>open(m),favorite:true,onFavorite:()=>widget.toggle(m));}));}
>>>>>>> origin/main
