import 'package:flutter/material.dart';
import 'package:trip_mate/app/theme/app_colors.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({
    super.key, required this.text, required this.actionText, required this.onPressed,
  });

final String text ;
final String actionText ;
final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          
          style: TextStyle(color: AppColors.primary),
        ),
        TextButton(
          onPressed: onPressed,
          //  
          child:  Text (actionText),
        ),
      ],
    );
  }
}