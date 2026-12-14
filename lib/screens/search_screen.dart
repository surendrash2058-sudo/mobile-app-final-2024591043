<<<<<<< HEAD
import 'package:material_ui/material_ui.dart';

=======
import 'dart:async';
import 'package:flutter/material.dart';
>>>>>>> origin/main
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';
<<<<<<< HEAD

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealService mealService = MealService();
  final TextEditingController searchController = TextEditingController();

  List<Meal> meals = [];
  bool isLoading = false;
  bool hasSearched = false;
  String? errorMessage;

  Future<void> searchMeals() async {
    final query = searchController.text.trim();

    if (query.isEmpty) {
      setState(() {
        meals = [];
        hasSearched = false;
        errorMessage = 'Please enter a recipe name.';
      });
      return;
    }

    setState(() {
      isLoading = true;
      hasSearched = true;
      errorMessage = null;
      meals = [];
    });

    try {
      final result = await mealService.searchMeals(query);

      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not search recipes. Please try again.';
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Recipes'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search recipes...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    setState(() {
                      meals = [];
                      hasSearched = false;
                      errorMessage = null;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (_) => searchMeals(),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : searchMeals,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Search'),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : errorMessage != null
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                errorMessage!,
                                textAlign: TextAlign.center,
                              ),
                              if (searchController.text.trim().isNotEmpty &&
                                  hasSearched) ...[
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  onPressed: searchMeals,
                                  child: const Text('Retry'),
                                ),
                              ],
                            ],
                          ),
                        )
                      : meals.isEmpty
                          ? Center(
                              child: Text(
                                hasSearched
                                    ? 'No recipes found. Try another search.'
                                    : 'Search for your favorite recipes.',
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 16),
                              ),
                            )
                          : GridView.builder(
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
            ),
          ],
        ),
      ),
    );
  }
}
=======
class SearchScreen extends StatefulWidget{final MealApi api;final Set<String> favorites;final Future<void> Function(Meal) toggle;const SearchScreen({super.key,required this.api,required this.favorites,required this.toggle});@override State<SearchScreen> createState()=>_SearchScreenState();}
class _SearchScreenState extends State<SearchScreen>{final controller=TextEditingController();Timer? timer;Future<List<Meal>>? future;String query='';void search(String v){timer?.cancel();timer=Timer(const Duration(milliseconds:400),(){final q=v.trim();setState((){query=q;future=q.isEmpty?null:widget.api.searchMeals(q);});});}void open(Meal m)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>MealDetailScreen(mealId:m.id,api:widget.api,favorite:widget.favorites.contains(m.id),onFavorite:()=>widget.toggle(m))));@override void dispose(){timer?.cancel();controller.dispose();super.dispose();}
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Search recipes')),body:Column(children:[Padding(padding:const EdgeInsets.all(16),child:TextField(controller:controller,onChanged:search,decoration:InputDecoration(hintText:'Search by meal name',prefixIcon:const Icon(Icons.search),suffixIcon:IconButton(onPressed:(){controller.clear();setState((){query='';future=null;});},icon:const Icon(Icons.close)),filled:true,border:OutlineInputBorder(borderRadius:BorderRadius.circular(16),borderSide:BorderSide.none)))),Expanded(child:future==null?const Center(child:Text('Type a meal name to search.')):FutureBuilder<List<Meal>>(future:future,builder:(c,s){if(s.connectionState==ConnectionState.waiting)return const Center(child:CircularProgressIndicator());if(s.hasError)return Center(child:Column(mainAxisSize:MainAxisSize.min,children:[const Text('Search failed.'),TextButton(onPressed:()=>setState(()=>future=widget.api.searchMeals(query)),child:const Text('Retry'))]));final a=s.data??[];if(a.isEmpty)return const Center(child:Text('No matching meals found.'));return GridView.builder(padding:const EdgeInsets.all(12),itemCount:a.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:.88),itemBuilder:(c,i)=>MealCard(meal:a[i],onTap:()=>open(a[i]),favorite:widget.favorites.contains(a[i].id),onFavorite:()=>widget.toggle(a[i])));} ))]));}
>>>>>>> origin/main
