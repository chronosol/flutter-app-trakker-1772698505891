import 'package:shared_preferences/shared_preferences.dart';

abstract class FitnessRepository {
  Future<void> saveFitnessData(String data);
  Future<String?> getFitnessData();
}

class FitnessRepositoryImpl extends FitnessRepository {
  @override
  Future<void> saveFitnessData(String data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fitnessData', data);
  }

  @override
  Future<String?> getFitnessData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('fitnessData');
  }
}
