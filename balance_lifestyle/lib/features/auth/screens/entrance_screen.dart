import 'package:balance_lifestyle/features/auth/screens/login_screen.dart';
import 'package:balance_lifestyle/features/auth/screens/signup_screen.dart';
import 'package:balance_lifestyle/features/auth/widgets/auth_logo_header.dart';
import 'package:balance_lifestyle/features/auth/widgets/entrance_page.dart';
import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

class EntranceScreen extends StatelessWidget {
  const EntranceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 4),
              //Widget auth logo
              AuthLogoHeader(),
              const Spacer(flex: 2),
              //Widget entrance screen
              EntrancePage(
                onLoginPressed: () {
                  //Lógica de acción para LOGIN(mostrar pantalla de login/entrada)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginScreen(
                        
                      ),
                    ),
                  );
                },
                onSignUpPressed: () {
                  //Lógica de acción para SIGN UP/registrar usuario-> MOSTRAR pantalla Sign Up
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SignupScreen(
                        
                      ),
                    ),
                  );
                },
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}
