<<<<<<< HEAD
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/meal_api.dart';
import 'meal_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MealService mealService = MealService();

  List<Category> categories = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      final result = await mealService.getCategories();

      if (!mounted) return;

      setState(() {
        categories = result;
        isLoading = false;
        errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not load categories.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FlavorHub',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.pushNamed(context, '/about');
            },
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
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            isLoading = true;
                            errorMessage = null;
                          });
                          loadCategories();
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : categories.isEmpty
                  ? const Center(
                      child: Text('No categories found.'),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Explore Categories',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Expanded(
                            child: RefreshIndicator(
                              onRefresh: loadCategories,
                              child: GridView.builder(
                                physics:
                                    const AlwaysScrollableScrollPhysics(),
                                itemCount: categories.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.9,
                                ),
                                itemBuilder: (context, index) {
                                  final category = categories[index];

                                  return Card(
                                    elevation: 3,
                                    clipBehavior: Clip.antiAlias,
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                MealListScreen(
                                              category: category,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Column(
                                        children: [
                                          Expanded(
                                            child: Image.network(
                                              category.image,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error,
                                                  stackTrace) {
                                                return const Center(
                                                  child: Icon(
                                                    Icons.restaurant,
                                                    size: 45,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(12),
                                            child: Text(
                                              category.name,
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
    );
  }
}
=======
import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_list_screen.dart';
import 'meal_detail_screen.dart';
class HomeScreen extends StatefulWidget {final MealApi api;final Set<String> favorites;final Future<void> Function(Meal) toggle;const HomeScreen({super.key,required this.api,required this.favorites,required this.toggle});@override State<HomeScreen> createState()=>_HomeScreenState();}
class _HomeScreenState extends State<HomeScreen>{late Future<List<MealCategory>> future;@override void initState(){super.initState();future=widget.api.getCategories();}Future<void> random()async{try{final m=await widget.api.getRandomMeal();if(!mounted)return;if(m!=null)Navigator.push(context,MaterialPageRoute(builder:(_)=>MealDetailScreen(mealId:m.id,api:widget.api,favorite:widget.favorites.contains(m.id),onFavorite:()=>widget.toggle(m))));}catch(e){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Could not load a random recipe.')));}}
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Recipe Explorer',style:TextStyle(fontWeight:FontWeight.w800)),actions:[IconButton(onPressed:()=>showAboutDialog(context:context,applicationName:'Recipe Explorer',applicationVersion:'1.0.0',children:const[Text('Student: Surendra Shahi'),Text('Student ID: 2024591043'),Text('Flutter app using TheMealDB API.')]),icon:const Icon(Icons.info_outline))]),body:RefreshIndicator(onRefresh:()async=>setState(()=>future=widget.api.getCategories()),child:ListView(padding:const EdgeInsets.all(16),children:[Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(color:const Color(0xFFFFE5D8),borderRadius:BorderRadius.circular(20)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Cook something great today.',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),const SizedBox(height:8),const Text('Discover meals from around the world.'),const SizedBox(height:12),FilledButton.icon(onPressed:random,icon:const Icon(Icons.casino),label:const Text('Random meal'))]),),const SizedBox(height:22),const Text('Explore categories',style:TextStyle(fontSize:21,fontWeight:FontWeight.bold)),const SizedBox(height:12),FutureBuilder<List<MealCategory>>(future:future,builder:(c,s){if(s.connectionState==ConnectionState.waiting)return const Padding(padding:EdgeInsets.all(35),child:Center(child:CircularProgressIndicator()));if(s.hasError)return Center(child:Column(children:[const Text('Could not load categories.'),TextButton(onPressed:()=>setState(()=>future=widget.api.getCategories()),child:const Text('Retry'))]));final a=s.data??[];return GridView.builder(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),itemCount:a.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:1.1),itemBuilder:(c,i)=>InkWell(borderRadius:BorderRadius.circular(16),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>MealListScreen(category:a[i].name,api:widget.api,favorites:widget.favorites,toggle:widget.toggle))),child:Card(clipBehavior:Clip.antiAlias,child:Column(children:[Expanded(child:Image.network(a[i].imageUrl,fit:BoxFit.contain,errorBuilder:(_,__,___)=>const Icon(Icons.restaurant,size:45))),Padding(padding:const EdgeInsets.all(10),child:Text(a[i].name,style:const TextStyle(fontWeight:FontWeight.bold)))]))));})])));}
>>>>>>> origin/main
