
import 'package:flutter/material.dart';

class SideBySidePage extends StatelessWidget {
  const SideBySidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Side by Side Layout'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Use a Row for wide screens and a Column for narrow screens
          if (constraints.maxWidth > 600) {
            // Desktop/Tablet layout
            return const Row(
              children: [
                Expanded(
                  child: _ColoredContainer(
                    color: Colors.blue,
                    text: 'Container 1',
                  ),
                ),
                Expanded(
                  child: _ColoredContainer(
                    color: Colors.green,
                    text: 'Container 2',
                  ),
                ),
              ],
            );
          } else {
            // Mobile layout
            return const Column(
              children: [
                Expanded(
                  child: _ColoredContainer(
                    color: Colors.blue,
                    text: 'Container 1',
                  ),
                ),
                Expanded(
                  child: _ColoredContainer(
                    color: Colors.green,
                    text: 'Container 2',
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}

class _ColoredContainer extends StatelessWidget {
  final Color color;
  final String text;

  const _ColoredContainer({
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
