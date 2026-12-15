import 'package:balance_lifestyle/shared/screens/under_development_screen.dart';
import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

class MenuNavegador extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: AppColors.background,
      elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),label: "Home"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle_rounded),label:"Tracker"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box),label: "Add"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_basket_rounded),label: "Shopping"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),label: "Profile"
          ),
        ], 
        currentIndex: 0,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.primaryLight,
        type: BottomNavigationBarType.fixed,
        //aqui ma ir evento de elegir icono  para mostrar su página correspondiente
        onTap: (index) {
        // TODO: Manejar el evento de cambio de página
        // Acción al tocar cada sección -> Mostrar pantalla en modo de desarrollo
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UnderDevelopmentScreen()),
          );
      },
    );
    
  }
}
