import 'package:flutter/material.dart';
import '../pages/example_scroll_images.dart';
import '../pages/example_scroll_vertical.dart';
import '../pages/example_scroll_horizontal.dart';
import '../pages/example_scroll_with_scrollbar.dart';
import '../pages/responsive_layout_page.dart';
import '../pages/side_by_side_page.dart';
import '../pages/platform_specific_page.dart';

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
          ListTile(
            title: const Text('Scroll con Imágenes'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExampleScrollImages()),
            ),
          ),
          ListTile(
            title: const Text('Responsive Layout'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ResponsiveLayoutPage()),
            ),
          ),
          ListTile(
            title: const Text('Side by Side Layout'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SideBySidePage()),
            ),
          ),
          ListTile(
            title: const Text('Verificador de Plataforma'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PlatformSpecificPage()),
            ),
          ),
        ],
      ),
    );
  }
}
