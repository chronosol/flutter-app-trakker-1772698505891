import 'package:flutter/material.dart';

class FitnessStatWidget extends StatelessWidget {
  final String stat;

  const FitnessStatWidget({Key? key, required this.stat}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          stat,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
