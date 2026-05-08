import 'package:flutter/material.dart';
import 'package:flutter_firebase/pages/crud/crud_operation.dart';
import 'package:flutter_firebase/pages/store_data_information.dart';
import 'package:flutter_firebase/pages/todo/todo.dart';
import 'package:flutter_firebase/screens/bottom_navigation_item.dart';
import 'package:flutter_firebase/screens/home.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  Menus currentIndex = Menus.home;

  final pages = [
    const Home(),
    const CrudOperation(),
    const StoreDataInformation(),
    const Todo(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: pages[currentIndex.index],

      bottomNavigationBar: MyBottomNavigation(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
      ),
    );
  }
}

enum Menus { home, crud, data, todo }

class MyBottomNavigation extends StatelessWidget {
  final Menus currentIndex;
  final ValueChanged<Menus> onTap;

  const MyBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      margin: const EdgeInsets.only(left: 8, right: 8, bottom: 5),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 15,
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(1, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: MyBottomNavigationItem(
                      onPressed: () => onTap(Menus.home),
                      icon: const Icon(Icons.home_outlined),
                      current: currentIndex,
                      name: Menus.home,
                    ),
                  ),
                  Expanded(
                    child: MyBottomNavigationItem(
                      onPressed: () => onTap(Menus.crud),
                      icon: const Icon(Icons.edit_note_outlined),
                      current: currentIndex,
                      name: Menus.crud,
                    ),
                  ),
                  Expanded(
                    child: MyBottomNavigationItem(
                      onPressed: () => onTap(Menus.data),
                      icon: const Icon(Icons.data_array_outlined),
                      current: currentIndex,
                      name: Menus.data,
                    ),
                  ),
                  Expanded(
                    child: MyBottomNavigationItem(
                      onPressed: () => onTap(Menus.todo),
                      icon: const Icon(Icons.task_outlined),
                      current: currentIndex,
                      name: Menus.todo,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
