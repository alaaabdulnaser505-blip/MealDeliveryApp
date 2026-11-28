
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:go_router/go_router.dart";
import "package:tripora/features/home/widgets/button_nav.dart";
import "package:tripora/features/home/widgets/food_courses.dart";
import "package:tripora/features/home/widgets/recipe_container.dart";
import "../../core/routing/app_routes.dart";
import "../../core/theme/app_colors.dart";
import "../../core/theme/app_text_styles.dart";
import "cubit/home_cubit.dart";
import "cubit/home_state.dart";


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController dishSearched = TextEditingController();

  @override
  void dispose() {
    dishSearched.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xffFAFAFA),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: AppColors.darkRed,
                height: height * 0.055,
                width: double.infinity,
              ),
              Container(
                constraints: BoxConstraints(
                  minHeight: height * 0.27,
                ),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.brightRed,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.06,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.025),
                      Text(
                        "Hello Sandrica!",
                        style: AppTextStyles.titleBold,
                      ),
                      SizedBox(height: height * 0.014),
                      Text(
                        "What would you like to make?",
                        style: AppTextStyles.bodySmall,
                      ),
                      SizedBox(height: height * 0.025),
                      TextField(
                        controller: dishSearched,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.all(width * 0.04),
                          prefixIcon: const Icon(Icons.search),
                          hint: const Text(
                            'Search "dish"',
                            style: TextStyle(fontSize: 18),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(120),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(120),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(120),
                          ),
                        ),
                        onTap: () {
                          context.go(AppRouter.search);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: height * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Trending Recipes",
                    style: AppTextStyles.categoryTitle,
                  ),
                  TextButton(
                    onPressed: () {
                      context.go(AppRouter.trendingRecipes);
                    },
                    child: Text(
                      "View All",
                      style: AppTextStyles.viewAllRed,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.01),
              SizedBox(
                height: height * 0.33,
                child: BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeSuccess) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.recipes.length,
                        itemBuilder: (context, i) {
                          final recipe = state.recipes[i];

                          return RecipeContainer(
                            height: height,
                            width: width,
                            dishName: recipe.dishName,
                            dishDescription: recipe.dishDescription,
                            time: recipe.time,
                            price: recipe.price,
                            imagePath: recipe.imagePath,
                            rating: recipe.rating,
                            ontap: () {},
                          );
                        },
                      );
                    } else if (state is HomeLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.darkRed,
                        ),
                      );
                    } else {
                      return const Text("Error");
                    }
                  },
                ),
              ),
              SizedBox(height: height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Comfort Food Classics",
                    style: AppTextStyles.categoryTitle,
                  ),
                  Text(
                    "View All",
                    style: AppTextStyles.viewAllRed,
                  ),
                ],
              ),
              SizedBox(height: height * 0.03),
              SizedBox(
                height: height * 0.33,
                child: BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeSuccess) {
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.recipes.length,
                        itemBuilder: (context, i) {
                          final recipe = state.recipes[i];

                          return RecipeContainer(
                            height: height,
                            width: width,
                            dishName: recipe.dishName,
                            dishDescription: recipe.dishDescription,
                            time: recipe.time,
                            price: recipe.price,
                            imagePath: recipe.imagePath,
                            rating: recipe.rating,
                            ontap: () {},
                          );
                        },
                      );
                    } else if (state is HomeLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.darkRed,
                        ),
                      );
                    } else {
                      return const Text("Error");
                    }
                  },
                ),
              ),
              SizedBox(height: height * 0.06),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Text(
                  "Endless Culinary Journey",
                  style: AppTextStyles.categoryTitle,
                ),
              ),
              SizedBox(height: height * 0.02),
              TabBar(
                labelColor: AppColors.darkRed,
                indicatorColor: AppColors.darkRed,
                tabs: const [
                  Tab(text: "Main Courses"),
                  Tab(text: "Appetizers"),
                  Tab(text: "Side Dishes"),
                ],
              ),
              SizedBox(
                height: height * 0.7,
                width: width,
                child: BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeSuccess) {
                      return TabBarView(
                        children: [
                          FoodCourses(recipeList: state.mainCourses),
                          FoodCourses(recipeList: state.appetizers),
                          FoodCourses(recipeList: state.sideDishes),
                        ],
                      );
                    } else if (state is HomeLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.darkRed,
                        ),
                      );
                    } else {
                      return const Text("Error");
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: const CustomBottomNavBar(
          currentIndex: 0,
        ),
      ),
    );
  }
}
