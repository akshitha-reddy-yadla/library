import 'package:flutter_riverpod/flutter_riverpod.dart';

final pdfPathProvider = StateProvider<String?>((ref) => null);

final pdfPickerProvider = FutureProvider<void>((ref) async {
  // final result = await FilePicker.platform.pickFiles(
  //   type: FileType.custom,
  //   allowedExtensions: ['pdf'],
  // );

  // if (result != null && result.files.single.path != null) {
  //   ref.read(pdfPathProvider.notifier).state = result.files.single.path!;
  // }
});
