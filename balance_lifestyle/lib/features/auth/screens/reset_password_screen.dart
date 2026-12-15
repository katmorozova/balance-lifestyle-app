import 'package:balance_lifestyle/features/auth/widgets/auth_logo_header.dart';
import 'package:balance_lifestyle/features/auth/widgets/reset_page.dart';
import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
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