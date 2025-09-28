
import 'package:flutter/material.dart';

class HomeDevicesGrid extends StatelessWidget {
  const HomeDevicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Hasica's Home", style: Theme.of(context).textTheme.titleMedium),
            Row(
              children: [
                const Icon(Icons.opacity, color: Colors.blue, size: 16),
                Text(' 25%', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(width: 16),
                const Icon(Icons.thermostat, color: Colors.orange, size: 16),
                Text(' 25°C', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(width: 16),
                Text('Living Room ', style: Theme.of(context).textTheme.bodyMedium),
                const Icon(Icons.keyboard_arrow_down, size: 16),
              ],
            )
          ],
        ),
        const SizedBox(height: 20),
        // Row ichidagi Expanded bilan bog'liq xatoni tuzatish
        Row(
          children: [
            Expanded(
              child: _buildDeviceCard(context, 'Refrigerator', Icons.kitchen, true, const Color(0xFF37375A)),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildDeviceCard(context, 'Temperature', Icons.thermostat, true, Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildDeviceCard(context, 'Air Conditioner', Icons.ac_unit, false, const Color(0xFF37375A)),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildDeviceCard(context, 'Lights', Icons.lightbulb_outline, false, const Color(0xFF37375A)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDeviceCard(BuildContext context, String name, IconData icon, bool isOn, Color color) {
    return Container(
      height: 140, // Aniq balandlik beramiz
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Spacer o'rniga
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(isOn ? 'ON' : 'OFF', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
              Switch(
                value: isOn,
                onChanged: (value) {},
                activeTrackColor: Colors.white.withOpacity(0.5),
                activeColor: Colors.white,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                trackOutlineWidth: MaterialStateProperty.all(0),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 30, color: Colors.white),
              const SizedBox(height: 8),
              Text(name, style: Theme.of(context).textTheme.bodyMedium, overflow: TextOverflow.ellipsis),
            ],
          ),
        ],
      ),
    );
  }
}
