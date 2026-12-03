import 'package:balance_lifestyle/features/auth/widgets/auth_logo_header.dart';
import 'package:balance_lifestyle/features/auth/widgets/reset_page.dart';
import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 32.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //const Spacer(flex: 4),
                //Widget auth logo
                AuthLogoHeader(),
                const SizedBox(height: 50),
                //const Spacer(flex: 2),
                //Widget entrance screen
                ResetPage(
                  onResetPressed: () {
                    //Lógica de acción para resetaer contraseña -> VOLVER A LA PANTALLA DE LOGIN
                  },
                ),
                // const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }

}