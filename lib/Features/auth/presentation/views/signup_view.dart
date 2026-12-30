import 'package:flutter/material.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/widgets/signup_view_body.dart';
import 'package:fruits_e_commerce/core/widgets/custome_app_bar.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});
  static const routeName = 'signup';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context, title: 'حساب جديد'),
      body: SignupViewBody(),
    );
  }
}
