import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/fitness_repository_impl.dart';

final fitnessControllerProvider = Provider((ref) => FitnessController(ref.read));

class FitnessController {
  final Reader read;
  FitnessController(this.read);

  Future<void> saveData(String data) async {
    await read(fitnessRepositoryProvider).saveFitnessData(data);
  }

  Future<String?> fetchData() async {
    return await read(fitnessRepositoryProvider).getFitnessData();
  }
}

final fitnessRepositoryProvider = Provider<FitnessRepository>((ref) {
  return FitnessRepositoryImpl();
});
