import 'package:flutter/material.dart';

class FitnessStatWidget extends StatelessWidget {
  final String label;
  final int value;

  const FitnessStatWidget({
    Key? key,
    required this.label,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Text(
          '$value',
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ],
    );
  }
}
