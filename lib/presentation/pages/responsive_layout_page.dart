
import 'package:flutter/material.dart';

class ResponsiveLayoutPage extends StatelessWidget {
  const ResponsiveLayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive Layout'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Define breakpoints for screen sizes
          final isSmallScreen = constraints.maxWidth < 600;
          final isMediumScreen =
              constraints.maxWidth >= 600 && constraints.maxWidth < 1200;
          final isLargeScreen = constraints.maxWidth >= 1200;

          // Adjust font size based on screen width
          double titleFontSize = isSmallScreen ? 24 : (isMediumScreen ? 32 : 48);
          double bodyFontSize = isSmallScreen ? 14 : (isMediumScreen ? 16 : 20);

          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    '¡Hola Mundo!',
                    style: TextStyle(
                      fontSize: titleFontSize,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Esta es una pantalla de diseño adaptable. El tamaño de la fuente y la disposición de los widgets cambian según el ancho de la pantalla.',
                    style: TextStyle(
                      fontSize: bodyFontSize,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  // Conditionally render widgets based on screen size
                  if (isLargeScreen)
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, size: 50, color: Colors.amber),
                        SizedBox(width: 20),
                        Text('¡Pantalla grande detectada!'),
                        SizedBox(width: 20),
                        Icon(Icons.star, size: 50, color: Colors.amber),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
