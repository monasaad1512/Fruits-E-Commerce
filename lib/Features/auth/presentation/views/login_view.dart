import 'package:flutter/material.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/widgets/login_view_body.dart';
import 'package:fruits_e_commerce/core/utils/text_styles.dart';
import 'package:fruits_e_commerce/core/widgets/custome_app_bar.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  static const routeName = 'login';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context, title: 'تسجيل دخول'),
      body: LoginViewBody(),
    );
  }

 
}
