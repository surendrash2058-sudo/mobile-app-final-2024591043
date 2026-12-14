<<<<<<< HEAD
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_service.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({
    super.key,
    required this.mealId,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealService mealService = MealService();
  final FavoriteService favoriteService = FavoriteService();

  Meal? meal;
  bool isLoading = true;
  bool isFavorite = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  Future<void> loadMeal() async {
    try {
      final result = await mealService.getMealDetails(widget.mealId);
      final favorite = await favoriteService.isFavorite(widget.mealId);

      if (!mounted) return;

      setState(() {
        meal = result;
        isFavorite = favorite;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not load recipe details.';
        isLoading = false;
      });
    }
  }

  Future<void> toggleFavorite() async {
    if (isFavorite) {
      await favoriteService.removeFavorite(widget.mealId);
    } else {
      await favoriteService.addFavorite(widget.mealId);
    }

    if (!mounted) return;

    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: toggleFavorite,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.white,
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(child: Text(errorMessage!))
              : meal == null
                  ? const Center(child: Text('Recipe not found'))
                  : SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.network(
                                meal!.image,
                                width: double.infinity,
                                height: 230,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(height: 20),

                            Text(
                              meal!.name,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text('Category: ${meal!.category}'),
                            Text('Area: ${meal!.area}'),

                            const SizedBox(height: 20),

                            const Text(
                              'Ingredients',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            ...List.generate(
                              meal!.ingredients.length,
                              (index) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.circle,
                                      size: 8,
                                      color: Colors.deepOrange,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        '${meal!.ingredients[index]} - ${meal!.measures[index]}',
                                        style: const TextStyle(fontSize: 16),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            const Text(
                              'Instructions',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              meal!.instructions,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
    );
  }
}
=======
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
class MealDetailScreen extends StatefulWidget {
 final String mealId; final MealApi api; final bool favorite; final VoidCallback onFavorite;
 const MealDetailScreen({super.key,required this.mealId,required this.api,required this.favorite,required this.onFavorite});
 @override State<MealDetailScreen> createState()=>_MealDetailScreenState();
}
class _MealDetailScreenState extends State<MealDetailScreen>{late Future<Meal?> future; @override void initState(){super.initState();future=widget.api.getMealDetails(widget.mealId);}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Recipe details'),actions:[IconButton(onPressed:widget.onFavorite,icon:Icon(widget.favorite?Icons.favorite:Icons.favorite_border,color:widget.favorite?Colors.red:null))]),body:FutureBuilder<Meal?>(future:future,builder:(context,s){if(s.connectionState==ConnectionState.waiting)return const Center(child:CircularProgressIndicator());if(s.hasError)return Center(child:Column(mainAxisSize:MainAxisSize.min,children:[const Text('Could not load recipe.'),TextButton(onPressed:()=>setState(()=>future=widget.api.getMealDetails(widget.mealId)),child:const Text('Retry'))]));final m=s.data;if(m==null)return const Center(child:Text('Recipe not found.'));return ListView(children:[Image.network(m.imageUrl,height:250,fit:BoxFit.cover,errorBuilder:(_,__,___)=>const SizedBox(height:180,child:Icon(Icons.restaurant,size:60))),Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(m.name,style:const TextStyle(fontSize:26,fontWeight:FontWeight.bold)),Wrap(spacing:8,children:[if(m.category!=null)Chip(label:Text(m.category!)),if(m.area!=null)Chip(label:Text(m.area!))]),const SizedBox(height:12),const Text('Ingredients',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),...m.ingredients.map((x)=>Padding(padding:const EdgeInsets.symmetric(vertical:4),child:Text('•  $x'))),const SizedBox(height:18),const Text('Instructions',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:8),Text((m.instructions??'No instructions available.').trim(),style:const TextStyle(height:1.5)),if((m.youtube??'').isNotEmpty)const Padding(padding:EdgeInsets.only(top:12),child:Text('A video recipe link is included in TheMealDB data.'))]))]);}));}
>>>>>>> origin/main
