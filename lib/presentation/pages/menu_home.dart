import 'package:flutter/material.dart';
import '../../core/theme/text_styles.dart';
import '../widgets/app_drawer.dart';

class MenuHome extends StatelessWidget {
  const MenuHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejemplos de Scroll')),
      drawer: const AppDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bienvenido', style: AppTextStyles.title),
            const SizedBox(height: 10),
            Text('Selecciona un ejemplo desde el menú lateral',
                style: AppTextStyles.subtitle),
          ],
        ),
      ),
    );
  }
}
