import 'package:flutter/material.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/widgets/dont_have_account_widget.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/widgets/or_divider.dart';
import 'package:fruits_e_commerce/Features/auth/presentation/views/widgets/social_login_button.dart';
import 'package:fruits_e_commerce/constants.dart';
import 'package:fruits_e_commerce/core/utils/app_colors.dart';
import 'package:fruits_e_commerce/core/utils/app_images.dart';
import 'package:fruits_e_commerce/core/utils/text_styles.dart';
import 'package:fruits_e_commerce/core/widgets/custom_button.dart';
import 'package:fruits_e_commerce/core/widgets/custome_text_form_field.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kHorizantalPadding),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 24),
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

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'نسيت كلمة المرور؟',
                  style: TextStyles.semiBold13.copyWith(
                    color: AppColors.lightPrimaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 33),
            CustomButton(onPressed: () {}, text: 'تسجيل دخول'),
            const SizedBox(height: 33),

            DontHaveAnAccountWidget(),
            const SizedBox(height: 33),
            OrDivider(),
            const SizedBox(height: 16),

            SocialLoginButton(
              image: Assets.assetsImagesGoogleIcon,
              title: 'تسجيل بواسطة جوجل',
              onPressed: () {},
            ),
            const SizedBox(height: 16),

            SocialLoginButton(
              image: Assets.assetsImagesApplIcon,
              title: 'تسجيل بواسطةأبل',
              onPressed: () {},
            ),
            const SizedBox(height: 16),

            SocialLoginButton(
              image: Assets.assetsImagesFacebookIcon,
              title: 'تسجيل بواسطة فيسبوك',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
