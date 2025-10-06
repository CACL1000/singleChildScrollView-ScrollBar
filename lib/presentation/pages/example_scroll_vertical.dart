import 'package:flutter/material.dart';

class ExampleScrollVertical extends StatelessWidget {
  const ExampleScrollVertical({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scroll Vertical')),
      body: SingleChildScrollView(
        child: Column(
          children: List.generate(
            30,
            (index) => Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('Elemento número ${index + 1}'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
