import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import '../style/app_colors.dart';
import '../style/app_text_style.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isIOS =
        Theme.of(context).platform == TargetPlatform.iOS;
    if(isIOS){
      return SizedBox(
        width: 300,
        height: 40,
        child: CupertinoButton(
          color: AppColors.primary,
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? CircularProgressIndicator.adaptive(backgroundColor: AppColors.white,)
              : Text(text,),
        ),
      );
    }

    return SizedBox(
      width: 300,
      height: 40,
      child:ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
          ),
          onPressed: isLoading ? null : onPressed,
          child: isLoading
              ? CircularProgressIndicator.adaptive(backgroundColor: AppColors.primary,)
              : Text(text,
          style: AppTextStyle.title_13,
          )
      ),
    );
  }
}