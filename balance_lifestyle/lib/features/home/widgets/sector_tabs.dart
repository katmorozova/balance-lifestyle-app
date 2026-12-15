import 'package:balance_lifestyle/shared/screens/under_development_screen.dart';
import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SectorTabs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 3.0),
      child: GridView.count(
        crossAxisCount: 3,
        mainAxisSpacing: 10.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 1.15,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _createCard(context,'Wheel', 'assets/images/wheelColor.png'),
          _createCard(context, 'Goals', 'assets/images/goal.png'),
          _createCard(context, 'Wishlist', 'assets/images/wishlist.png'),
          _createCard(context, 'Habits', 'assets/images/interval.png'),
          _createCard(context, 'Planning', 'assets/images/project.png'),
          _createCard(context, 'Travel', 'assets/images/travel.png'),
          _createCard(context, 'Meditation', 'assets/images/lotus.png'),
          _createCard(context, 'To Do', 'assets/images/productivity.png'),
          _createCard(context, 'Weekly', 'assets/images/menu.png'),
        ],
      ),
    );
  }

  Widget _createCard(BuildContext context, String title, String imageRoute) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black26,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22.0)),
      child: InkWell(
        onTap: () {
          // Acción al tocar cada sección -> Mostrar pantalla en modo de desarrollo
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UnderDevelopmentScreen()),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 6.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Image.asset(imageRoute, fit: BoxFit.contain),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 9.5,
                  fontFamily: 'Georgia',
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
