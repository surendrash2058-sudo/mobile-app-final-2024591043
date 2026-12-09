import 'package:flutter/material.dart';
import '../models/meal.dart';
class MealCard extends StatelessWidget {
 final Meal meal; final VoidCallback onTap; final bool favorite; final VoidCallback onFavorite;
 const MealCard({super.key,required this.meal,required this.onTap,required this.favorite,required this.onFavorite});
 @override Widget build(BuildContext context)=>Card(clipBehavior:Clip.antiAlias,child:InkWell(onTap:onTap,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Expanded(child:Stack(fit:StackFit.expand,children:[Image.network(meal.imageUrl,fit:BoxFit.cover,errorBuilder:(_,__,___)=>const ColoredBox(color:Color(0xFFF1E9E2),child:Icon(Icons.restaurant,size:42))),Positioned(right:5,top:5,child:CircleAvatar(backgroundColor:Colors.white,child:IconButton(padding:EdgeInsets.zero,onPressed:onFavorite,icon:Icon(favorite?Icons.favorite:Icons.favorite_border,color:favorite?Colors.red:Colors.black87))))])),Padding(padding:const EdgeInsets.all(10),child:Text(meal.name,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontWeight:FontWeight.w700)))])));
}
