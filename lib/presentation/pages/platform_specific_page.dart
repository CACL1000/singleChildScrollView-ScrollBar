
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'dart:io' show Platform;

class PlatformSpecificPage extends StatelessWidget {
  const PlatformSpecificPage({super.key});

  // Helper method to get platform information
  (String, IconData) _getPlatformInfo() {
    if (kIsWeb) {
      return ('Rodando na Web', Icons.web);
    } else {
      if (Platform.isAndroid) {
        return ('Rodando no Android', Icons.android);
      } else if (Platform.isIOS) {
        return ('Rodando no iOS', Icons.apple);
      } else if (Platform.isLinux) {
        return ('Rodando no Desktop (Linux)', Icons.laptop_chromebook);
      } else if (Platform.isMacOS) {
        return ('Rodando no Desktop (macOS)', Icons.desktop_mac);
      } else if (Platform.isWindows) {
        return ('Rodando no Desktop (Windows)', Icons.desktop_windows);
      } else {
        return ('Plataforma desconhecida', Icons.device_unknown);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final (platformMessage, platformIcon) = _getPlatformInfo();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificador de Plataforma'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              platformIcon,
              size: 100,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 24),
            Text(
              platformMessage,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
