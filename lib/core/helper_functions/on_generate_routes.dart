import 'package:flutter/material.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/signin_view.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/signup_view.dart';
import 'package:fruits_e_commerce/Features/home/presentation/views/home_view.dart';
import 'package:fruits_e_commerce/Features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:fruits_e_commerce/Features/splash/presentation/views/splash_view.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(builder: (context) => const SplashView());
    case OnBoardingView.routeName:
      return MaterialPageRoute(builder: (context) => const OnBoardingView());
    case SigninView.routeName:
      return MaterialPageRoute(builder: (context) => const SigninView());
    case SignupView.routeName:
      return MaterialPageRoute(builder: (context) => const SignupView());
    case HomeView.routeName:
      return MaterialPageRoute(builder: (context) => const HomeView());
    default:
      return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}
