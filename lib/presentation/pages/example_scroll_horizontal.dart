import 'package:flutter/material.dart';

class ExampleScrollHorizontal extends StatelessWidget {
  const ExampleScrollHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scroll Horizontal')),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(
            20,
            (index) => Container(
              margin: const EdgeInsets.all(10),
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.blue[(index % 9 + 1) * 100],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  'Box ${index + 1}',
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
