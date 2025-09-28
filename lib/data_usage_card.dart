
import 'package:flutter/material.dart';

class DataUsageCard extends StatelessWidget {
  const DataUsageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250, // Fixed height for consistency
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Data Usa', style: Theme.of(context).textTheme.titleMedium),
          const Spacer(),
          Center(
            child: SizedBox(
              width: 150,
              height: 150,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: 0.7, // 70%
                    strokeWidth: 10,
                    backgroundColor: Theme.of(context).colorScheme.background,
                    valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).colorScheme.primary),
                  ),
                  Center(
                    child: Text(
                      '35GB',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 32),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
