
import 'package:flutter/material.dart';

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hi Hasica!', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Welcome Home! The air quality is good & Fresh you\ncan go out today',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Text('+23°C', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 42)),
              Text('Outdoor temperature', style: Theme.of(context).textTheme.bodyMedium),
              Text('Fuzzy cloudy weather', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 10)),
            ],
          ),
          // Placeholder for weather icon
          Icon(Icons.cloudy_snowing, size: 100, color: Colors.blue.shade200),
        ],
      ),
    );
  }
}
