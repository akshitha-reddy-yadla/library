import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../global_providers/pdf_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pdfPath = ref.watch(pdfPathProvider);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Welcome to your PDF Reader 📚",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.file_open),
              label: const Text("Pick a PDF"),
              onPressed: () async {
                await ref.read(pdfPickerProvider.future);
                final selected = ref.read(pdfPathProvider);
                if (selected != null) {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (_) => const PdfReaderScreen()),
                  // );
                }
              },
            ),
            const SizedBox(height: 20),
            if (pdfPath != null)
              Text(
                "Selected: ${pdfPath.split('/').last}",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}
