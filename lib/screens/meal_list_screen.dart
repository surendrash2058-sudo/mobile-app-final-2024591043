<<<<<<< HEAD
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
=======
import 'package:flutter/material.dart';
>>>>>>> origin/main
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';
<<<<<<< HEAD

class MealListScreen extends StatefulWidget {
  final Category category;

  const MealListScreen({
    super.key,
    required this.category,
  });

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealService mealService = MealService();

  List<Meal> meals = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    try {
      final result = await mealService.getMealsByCategory(
        widget.category.name,
      );

      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
        errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not load recipes.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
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
                        onPressed: () {
                          setState(() {
                            isLoading = true;
                            errorMessage = null;
                          });
                          loadMeals();
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : meals.isEmpty
                  ? const Center(
                      child: Text('No recipes found.'),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: meals.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.8,
                      ),
                      itemBuilder: (context, index) {
                        return MealCard(
                          meal: meals[index],
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MealDetailScreen(
                                  mealId: meals[index].id,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
    );
  }
}
=======
class MealListScreen extends StatefulWidget {final String category;final MealApi api;final Set<String> favorites;final Future<void> Function(Meal) toggle;const MealListScreen({super.key,required this.category,required this.api,required this.favorites,required this.toggle});@override State<MealListScreen> createState()=>_MealListScreenState();}
class _MealListScreenState extends State<MealListScreen>{late Future<List<Meal>> future;@override void initState(){super.initState();future=widget.api.getMealsByCategory(widget.category);}void open(Meal m)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>MealDetailScreen(mealId:m.id,api:widget.api,favorite:widget.favorites.contains(m.id),onFavorite:()=>widget.toggle(m))));
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(widget.category)),body:FutureBuilder<List<Meal>>(future:future,builder:(context,s){if(s.connectionState==ConnectionState.waiting)return const Center(child:CircularProgressIndicator());if(s.hasError)return Center(child:Column(mainAxisSize:MainAxisSize.min,children:[const Text('Unable to load meals.'),TextButton(onPressed:()=>setState(()=>future=widget.api.getMealsByCategory(widget.category)),child:const Text('Retry'))]));final a=s.data??[];if(a.isEmpty)return const Center(child:Text('No meals found.'));return GridView.builder(padding:const EdgeInsets.all(12),itemCount:a.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:.88),itemBuilder:(c,i)=>MealCard(meal:a[i],onTap:()=>open(a[i]),favorite:widget.favorites.contains(a[i].id),onFavorite:()=>widget.toggle(a[i])));}));}
>>>>>>> origin/main
