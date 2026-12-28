import 'package:flutter/material.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/login_view.dart';
import 'package:fruits_e_commerce/Features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:fruits_e_commerce/constants.dart';
import 'package:fruits_e_commerce/core/services/shared_preferences_singleton.dart';
import 'package:fruits_e_commerce/core/utils/app_images.dart';
import 'package:svg_flutter/svg.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    navigateToOnBoarding();
    super.initState();
  }

  Future<void> navigateToOnBoarding() async {
    bool isOnBoardingSeen = SharedPreferencesSingleton.getBool(
      kIsOnBoardingViewSeen,
    ) ?? false;
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    if (isOnBoardingSeen) {
      Navigator.pushReplacementNamed(context, LoginView.routeName);
    } else {
      Navigator.pushReplacementNamed(context, OnBoardingView.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [SvgPicture.asset(Assets.assetsImagesPlant)],
        ),
        SvgPicture.asset(Assets.assetsImagesLogo),

        SvgPicture.asset(Assets.assetsImagesSplashBottom),
      ],
    );
  }
}
