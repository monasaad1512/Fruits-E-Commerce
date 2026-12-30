import 'package:flutter/material.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/widgets/have_an_account.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/widgets/terms_and_conditions.dart';
import 'package:fruits_e_commerce/constants.dart';
import 'package:fruits_e_commerce/core/widgets/custom_button.dart';
import 'package:fruits_e_commerce/core/widgets/custome_text_form_field.dart';

class SignupViewBody extends StatelessWidget {
  const SignupViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kHorizantalPadding),
        child: Column(
          children: [
            const SizedBox(height: 24),
            CustomeTextFormField(
              hintText: 'الاسم كامل',
              textInputType: TextInputType.name,
            ),
            const SizedBox(height: 16),

            CustomeTextFormField(
              hintText: 'البريد الإلكترونى',
              textInputType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),

            CustomeTextFormField(
              suffixIcon: Icon(
                Icons.remove_red_eye,
                color: const Color(0xFFC9CECF),
              ),
              hintText: 'كلمة المرور',
              textInputType: TextInputType.visiblePassword,
            ),
            const SizedBox(height: 16),

            TermsAndConditions(),
            const SizedBox(height: 30),
            CustomButton(onPressed: () {}, text: 'إنشاء حساب جديد'),
            const SizedBox(height: 26),

            HaveAnAccountWidget(),
          ],
        ),
      ),
    );
  }
}
