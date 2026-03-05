import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/fitness_controller.dart';

class TrackerScreen extends ConsumerWidget {
  const TrackerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final steps = ref.watch(fitnessProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Tracker'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Total Steps:',
            ),
            Text(
              '${steps.reduce((a, b) => a + b)}',
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(fitnessProvider.notifier).addSteps(1000),
        tooltip: 'Add Steps',
        child: const Icon(Icons.add),
      ),
    );
  }
}
