import 'package:flutter/material.dart';
import 'package:flutter_firebase/pages/main_page.dart';

class MyBottomNavigationItem extends StatelessWidget {
  final VoidCallback onPressed;
  final Icon icon;
  final Menus current;
  final Menus name;

  const MyBottomNavigationItem({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.current,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = current == name;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        color: Colors.transparent,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            IconTheme(
              data: IconThemeData(
                size: 25,
                color: isSelected ? Colors.purple : Colors.grey,
              ),
              child: icon,
            ),
          ],
        ),
      ),
    );
  }
}
