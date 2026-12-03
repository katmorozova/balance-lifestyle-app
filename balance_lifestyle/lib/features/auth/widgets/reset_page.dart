import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ResetPage extends StatelessWidget {
  final VoidCallback onResetPressed;

  const ResetPage({super.key, required this.onResetPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //Texto TITLE
            const Text(
              'TROUBLE SIGNING IN?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),

            //Texto SUBTITLE
            const SizedBox(
              width: 300,
              child: Text(
                "Enter your email address and we'll send you a link to reset your password",
                textAlign: TextAlign.center,
                softWrap: true,
                maxLines: 3,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  height: 1.4,
                  color: AppColors.textOnPrimary,
                ),
              ),
            ),
            const SizedBox(height: 20),

            //Textfield para introducir email
            SizedBox(
              width: 300,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: TextStyle(
                    color: AppColors.textOnPrimary,
                    fontFamily: 'Georgia',
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: AppColors.background),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: AppColors.background),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            //Botón RESET para resetear contraseña
            SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: onResetPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'RESET',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Georgia',
                    fontSize: 16,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
