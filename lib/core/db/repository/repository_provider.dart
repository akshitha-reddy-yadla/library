import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'base_repository.dart';

final repositoryProvider =
    Provider.family<BaseRepository<dynamic>, String>((ref, boxName) {
  throw UnimplementedError('Register repositories by feature');
});
