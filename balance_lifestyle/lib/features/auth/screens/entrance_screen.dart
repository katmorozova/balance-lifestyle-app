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
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                //Widget auth logo
                AuthLogoHeader(),
                const SizedBox(height: 30.0),
                //Widget entrance screen
                Expanded(
                  flex: 2,
                  child: EntrancePage(onLoginPressed: () {  }, onSignUpPressed: () {  },),
                ),
              const Spacer(),
              ],
            ),
        ),
      ),
    );
  }
}
