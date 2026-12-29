 import 'package:flutter/material.dart';
import 'package:fruits_e_commerce/core/utils/text_styles.dart';

AppBar buildAppBar(context, {required String title}) {
    return AppBar(
      backgroundColor: Colors.white,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Icon(Icons.arrow_back_ios_new),
      ),
      centerTitle: true,
      title: Text(title, style: TextStyles.bold19, textAlign: TextAlign.center),
    );
  }