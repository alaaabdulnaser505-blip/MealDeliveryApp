import "package:flutter/material.dart";
import "package:go_router/go_router.dart";
import "../../core/models/recipe_model.dart";

import "../../core/routing/app_routes.dart";
import "../../core/theme/app_colors.dart";
import "../../core/theme/app_text_styles.dart";
import "../home/widgets/recipe_list_tile.dart";

class TrendingRecipes extends StatefulWidget {
  final List<RecipeModel> recipeList;
  const TrendingRecipes({ required this.recipeList,super.key});

  @override
  State<TrendingRecipes> createState() => _TrendingRecipesState();
}

class _TrendingRecipesState extends State<TrendingRecipes> {
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    double height=MediaQuery.of(context).size.height;
    double width=MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: height*0.1,
        leading: IconButton(
          onPressed: (){
            context.go(AppRouter.home);
          },
          icon: Icon(Icons.arrow_back,color:Colors.white),
        ),
        backgroundColor: AppColors.darkRed,
        title: Text("Trending Recipes",
        style:AppTextStyles.titleBold.copyWith(color:Colors.white)),
        centerTitle: true,
      ),
      body:ListView.builder(
              scrollDirection: Axis.vertical,
      itemCount: widget.recipeList.length,
      itemBuilder: (context, i) {
        return RecipeListTile(
            height: height,
            width: width,
            imagePath: widget.recipeList[i].imagePath,
            dishName: widget.recipeList[i].dishName,
            dishDescription: widget.recipeList[i].dishDescription,
            time: widget.recipeList[i].time,
            price: widget.recipeList[i].price,
            rating: widget.recipeList[i].rating);
      }),

    );
  }
}
