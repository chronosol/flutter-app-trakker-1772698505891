import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/fitness_controller.dart';

class TrackerScreen extends ConsumerWidget {
  const TrackerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Tracker'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Fitness Tracker Screen'),
            ElevatedButton(
              onPressed: () async {
                await ref.read(fitnessControllerProvider).saveData('Sample Data');
              },
              child: const Text('Save Data'),
            ),
          ],
        ),
      ),
    );
  }
}
