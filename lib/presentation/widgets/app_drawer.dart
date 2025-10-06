import 'package:flutter/material.dart';
import '../pages/example_scroll_vertical.dart';
import '../pages/example_scroll_horizontal.dart';
import '../pages/example_scroll_with_scrollbar.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF1565C0)),
            child: Center(
              child: Text(
                'Menú de Ejemplos',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
          ),
          ListTile(
            title: const Text('Scroll Vertical'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExampleScrollVertical()),
            ),
          ),
          ListTile(
            title: const Text('Scroll Horizontal'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExampleScrollHorizontal()),
            ),
          ),
          ListTile(
            title: const Text('Scroll con Scrollbar'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExampleScrollWithScrollbar()),
            ),
          ),
        ],
      ),
    );
  }
}
