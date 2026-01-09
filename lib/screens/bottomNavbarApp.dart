import 'package:flutter/material.dart';
import 'simple_label_screen.dart';
import 'todo_screen.dart';

class BottomNavbarApp extends StatefulWidget {
  const BottomNavbarApp({super.key});

  @override
  BottomNavbarAppState createState() {
    return BottomNavbarAppState();
  }
}

class BottomNavbarAppState extends State<BottomNavbarApp> {
  int currentPageIndex = 0;

  final List<Widget> _screens =  [

    TodoScreen(),
    SimpleLabelScreen(text: 'Screen 2'),
    SimpleLabelScreen(text: 'Screen 3'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: _screens[currentPageIndex],
      body:IndexedStack(
        index: currentPageIndex,
        children: _screens,
      ),

      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color.fromARGB(255, 101, 96, 139),
        indicatorColor: Colors.white,

        selectedIndex: currentPageIndex,

        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home),
            label: 'todo',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.edit),
            icon: Icon(Icons.edit_outlined),
            label: 'Tab 2',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.edit_note),
            icon: Icon(Icons.edit_note_outlined),
            label: 'Tab 3',
          ),
        ],
      ),
    );
  }
}
