import 'package:flutter/material.dart';
import 'package:fruits_e_commerce/core/utils/app_images.dart';
import 'package:fruits_e_commerce/core/utils/text_styles.dart';
import 'package:fruits_e_commerce/core/widgets/notification_widget.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: const NotificationWidget(),

      leading: Image.asset(Assets.assetsImagesProfileImage),
      title: Text(
        'أحمد مصطفى',
        textAlign: TextAlign.right,
        style: TextStyles.bold16,
      ),
    );
  }
}
