import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

class EntrancePage extends StatelessWidget {
  final VoidCallback onLoginPressed;
  final VoidCallback onSignUpPressed;

  const EntrancePage({
    super.key,
    required this.onLoginPressed,
    required this.onSignUpPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'BALANCE LIFESTYLE',
            style: TextStyle(
              letterSpacing: 0.5,
              fontFamily: 'Georgia',
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),

          Text(
            '"Life mindfully. Plan smartly."',
            style: TextStyle(
              letterSpacing: 0.3,
              fontFamily: 'Georgia',
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: AppColors.textOnPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 45),

          SizedBox(
            width: double.infinity,
            //Button for email entrance
            child: ElevatedButton(
              onPressed: onLoginPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 18.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: Text(
                'LOGIN with e-mail',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Georgia',
                  fontSize: 16,
                ),
              ),
            ),
          ),
          SizedBox(height: 15),

          //Button for register entrance
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSignUpPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 18.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: Text(
                'Sign Up',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Georgia',
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
