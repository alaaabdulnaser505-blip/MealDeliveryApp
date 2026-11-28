
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tripora/core/datasource/firebase_datasource.dart';
import 'package:tripora/features/profile/my_profile_screen.dart';
import 'package:tripora/features/profile/profile_screen.dart';
import 'package:tripora/features/splash/splash_screen_view.dart';
import 'core/routing/app_routes.dart';
import 'core/theme/app_theme.dart';

import 'features/home/cubit/home_cubit.dart';
import 'features/home/home_screen.dart';
 // اتأكدي من مسار الملف عندك
import 'features/search/search_screen.dart';
import 'features/trending_recipes/trending_recipes.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MealDeliveryApp());
}

class MealDeliveryApp extends StatelessWidget {
  const MealDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
//       routes: {
//         'home': (context) => BlocProvider(
//           create: (context) => HomeCubit()..getRecipes(),
//           child: HomeScreen(),
//         ),
//
//         'trending_recipes': (context) => BlocProvider(
//           create: (context) => HomeCubit()..getRecipes(),
//           child: TrendingRecipes(
//             recipeList: FirebaseDataSource().meals,
//           ),
//         ),
//
//         'search': (context) => SearchScreen(
//           allRecipes: FirebaseDataSource().meals,
//         ),
//
//         '/profile': (context) => const ProfileScreen(),
//
//         '/myprofile': (context) => const MyProfileScreen(),
//         "saved":(context)=>BlocProvider(
//   create: (context) => ShopCubit(),
//   child: SavedScreen(),
// )
//       },
    );
  }
}
