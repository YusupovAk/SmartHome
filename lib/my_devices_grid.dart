
import 'package:flutter/material.dart';

class MyDevicesGrid extends StatelessWidget {
  const MyDevicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('My Devices', style: Theme.of(context).textTheme.titleMedium),
            Row(
              children: [
                Text('ON', style: Theme.of(context).textTheme.bodyMedium),
                const Icon(Icons.keyboard_arrow_down, size: 16),
                const SizedBox(width: 10),
                const Icon(Icons.arrow_forward_ios, size: 14),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        // Expanded olib tashlandi va GridView sozlandi
        GridView.count(
          shrinkWrap: true, // GridView o'z balandligini kontentiga qarab belgilaydi
          physics: const NeverScrollableScrollPhysics(), // Scroll ichidagi scrollni o'chirish
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 1.5,
          children: [
            _buildDeviceCard(context, 'Refrigerator', Icons.kitchen, true, const Color(0xFF6A5ACD)),
            _buildDeviceCard(context, 'Router', Icons.router, true, const Color(0xFF00BFFF)),
            _buildDeviceCard(context, 'Music System', Icons.music_note, true, const Color(0xFFF08080)),
            _buildDeviceCard(context, 'Lamps', Icons.lightbulb, true, const Color(0xFF3CB371)),
          ],
        ),
      ],
    );
  }

  Widget _buildDeviceCard(BuildContext context, String name, IconData icon, bool isOn, Color color) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: color.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, size: 30, color: Colors.white),
              Switch(value: isOn, onChanged: (val) {}, activeColor: Colors.white),
            ],
          ),
          const Spacer(),
          Text(name, style: Theme.of(context).textTheme.bodyLarge),
          Text(isOn ? 'ON' : 'OFF', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70)),
        ],
      ),
    );
  }
}
