import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_app/core/error/app_exception.dart';

final errorProvider = StateProvider<AppException?>((ref) => null);
