import 'package:fitness_tracker/features/tracker/domain/entities/fitness_stat.dart';
import 'package:fitness_tracker/features/tracker/domain/repositories/fitness_repository.dart';

class FitnessRepositoryImpl implements FitnessRepository {
  @override
  Future<List<FitnessStat>> fetchStats() async {
    // Implement your data fetching logic here, could be calling an API or a local database
    return [
      FitnessStat(type: 'Steps', value: 10000),
      FitnessStat(type: 'Calories', value: 3000),
    ];
  }
}