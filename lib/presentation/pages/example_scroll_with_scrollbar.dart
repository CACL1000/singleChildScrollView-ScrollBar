import 'package:flutter/material.dart';

class ExampleScrollWithScrollbar extends StatefulWidget {
  const ExampleScrollWithScrollbar({super.key});

  @override
  State<ExampleScrollWithScrollbar> createState() =>
      _ExampleScrollWithScrollbarState();
}

class _ExampleScrollWithScrollbarState
    extends State<ExampleScrollWithScrollbar> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scroll con Scrollbar')),
      body: Scrollbar(
        
        controller: _scrollController,
        thumbVisibility: true,
        thickness: 8,
        radius: const Radius.circular(12),

        child: ListView.builder(
          controller: _scrollController,
          itemCount: 50,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.lightBlueAccent.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Contenido número ${index + 1}',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

