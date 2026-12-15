import 'package:balance_lifestyle/features/auth/screens/reset_password_screen.dart';
import 'package:balance_lifestyle/features/auth/widgets/auth_logo_header.dart';
import 'package:balance_lifestyle/features/auth/widgets/login_page.dart';
import 'package:balance_lifestyle/features/home/screens/home_page.dart';
import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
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
                LoginPage(
                  onResetPressed: () {
                    //Lógica de acción para resetaer contraseña -> MOSTRAR pantalla Reset password
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResetPasswordScreen(),
                      ),
                    );
                  },
                  onLoginPressed: () {
                    //Lógica de acción para LOGIN(mostrar pantalla de login/entrada)
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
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
