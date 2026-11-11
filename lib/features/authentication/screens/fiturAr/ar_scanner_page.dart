import 'package:flutter/material.dart';
import 'package:flutter_embed_unity/flutter_embed_unity.dart';

class ArScannerPage extends StatelessWidget {
  const ArScannerPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AR Menara Eiffel Scanner')),
      body: EmbedUnity(
        onMessageFromUnity: (String message) {
          // Tangkap pesan saat marker Menara Eiffel terdeteksi di Unity
          print("Pesan dari Unity: $message");
        },
      ),
    );
  }
}