import 'package:flutter_riverpod/flutter_riverpod.dart';

final fitnessProvider = StateNotifierProvider<FitnessController, List<int>>(
  (ref) => FitnessController(),
);

class FitnessController extends StateNotifier<List<int>> {
  FitnessController() : super([]);

  void addSteps(int steps) {
    state = [...state, steps];
  }
}
