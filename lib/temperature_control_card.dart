
import 'package:flutter/material.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';

class TemperatureControlCard extends StatelessWidget {
  const TemperatureControlCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 380, // Aniq balandlik berildi
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.thermostat, color: Theme.of(context).colorScheme.primary, size: 20),
                  const SizedBox(width: 8),
                  Text('Living Room', style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
              Row(
                children: [
                  Text('ON', style: Theme.of(context).textTheme.bodyMedium),
                  Switch(value: true, onChanged: (val) {}, activeColor: Colors.white),
                ],
              ),
            ],
          ),
          // Spacer o'rniga Expanded ishlatamiz, bu qolgan bo'sh joyni egallaydi
          Expanded(
            child: Center(
              child: SleekCircularSlider(
                appearance: CircularSliderAppearance(
                  customWidths: CustomSliderWidths(progressBarWidth: 15, trackWidth: 10),
                  customColors: CustomSliderColors(
                    trackColor: Theme.of(context).colorScheme.background,
                    progressBarColors: [Theme.of(context).colorScheme.primary, Colors.lightBlue.shade200],
                    dotColor: Colors.white,
                  ),
                  startAngle: 150,
                  angleRange: 240,
                  size: 220, // Slayder o'lchami
                  infoProperties: InfoProperties(
                    mainLabelStyle: Theme.of(context).textTheme.displayLarge!.copyWith(fontSize: 48),
                    bottomLabelText: '°C',
                    bottomLabelStyle: Theme.of(context).textTheme.titleLarge,
                    modifier: (double value) {
                      return value.toInt().toString();
                    },
                  ),
                ),
                min: 10,
                max: 30,
                initialValue: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
