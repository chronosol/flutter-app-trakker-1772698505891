import '../entities/fitness_stat.dart';

abstract class FitnessRepository {
  Future<FitnessStat> fetchFitnessData();
  Future<void> updateFitnessData(FitnessStat stat);
}
