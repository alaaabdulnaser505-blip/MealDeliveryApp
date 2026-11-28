import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tripora/features/auth/forgot_password/forgot_password_screen.dart';
import 'package:tripora/features/auth/sign_in/cubit/signin_cubit.dart';
import 'package:tripora/features/auth/sign_in/signin_screen_view.dart';
import 'package:tripora/features/auth/sign_up/cubit/signup_cubit.dart';
import 'package:tripora/features/auth/sign_up/sign_up_screen.dart';
import 'package:tripora/features/on_boarding/onboarding_screen_view.dart';
import 'package:tripora/features/splash/splash_screen2_view.dart';
import 'package:tripora/features/splash/splash_screen_view.dart';
import 'package:tripora/features/trending_recipes/trending_recipes.dart';
import '../../features/cart/cart_screen.dart';
import '../../features/cart/cubit/shop_cubit.dart';
import '../../features/home/cubit/home_cubit.dart';
import '../../features/home/home_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/search/cubit/search_cubit.dart';
import '../../features/search/search_screen.dart';
import '../datasource/firebase_datasource.dart';

class AppRouter {
  static const String home = '/home';
  static const String splash = '/splash';
  static const String splash2 = '/splash2';
  static const String onBoarding = '/onboarding';
  static const String signIn = '/signIn';
  static const String signUp = '/signup';
  static const String forgotPassword = '/forgotPassword';
  static const String saved = '/saved';
  static const String profile = '/profile';
  static const String trendingRecipes = '/trendingRecipes';
  static const String search = '/search';
  static const String cart = '/cart';



  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) {
     return SplashScreenView();
        },
      ),
      GoRoute(path: cart,builder: (context, state) => BlocProvider(
        create: (context)=>ShopCubit(),
        child: const CartScreen(),
      )),
      GoRoute(path: profile,builder: (context, state) => ProfileScreen(),),
      GoRoute(path:splash2,builder:(context, state){ return SplashScreen2View( );} ),
      GoRoute(path: onBoarding,builder: (context, state) => OnboardingPage(),),
      GoRoute(path: signUp,builder: (context, state) => BlocProvider(
        create: (context)=>SignUpCubit(),
         child: const SignUpScreen(),
      )),
      GoRoute(path: signIn,builder: (context, state) => BlocProvider(
    create:   (context)=>SignInCubit(),
        child: SignInScreen())
      ,),
      GoRoute(
  path: AppRouter.forgotPassword,
  builder: (context, state) => BlocProvider(
    create: (context) => SignInCubit(),
    child: const ForgotPasswordScreen(),
  ),
),
      GoRoute(path:home,builder:(context, state)=> BlocProvider(
          create: (context) => HomeCubit()..getRecipes(),
          child:HomeScreen())),
      GoRoute(path: search,builder: (context, state) => BlocProvider(
          create:   (context)=>SearchCubit(allRecipes: FirebaseDataSource().meals,),
          child: SearchScreen(allRecipes: FirebaseDataSource().meals,))
        ,),
      GoRoute(path: trendingRecipes,builder: (context, state) => TrendingRecipes(recipeList: FirebaseDataSource().meals),),
    ],
  );
}
