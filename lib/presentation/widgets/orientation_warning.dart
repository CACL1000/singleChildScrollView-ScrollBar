
import 'package:flutter/material.dart';

class OrientationWarning extends StatelessWidget {
  final Widget child;

  const OrientationWarning({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        if (orientation == Orientation.landscape) {
          return const Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.screen_rotation, size: 80, color: Colors.grey),
                  SizedBox(height: 20),
                  Text(
                    'Por favor, gire o dispositivo para o modo retrato',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        } else {
          return child;
        }
      },
    );
  }
}
