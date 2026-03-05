import '../entities/fitness_stat.dart';

abstract class FitnessRepository {
  Future<List<FitnessStat>> fetchStats();
}