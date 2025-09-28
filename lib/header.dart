
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Search Bar
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(30.0),
            ),
            child: TextField(
              style: Theme.of(context).textTheme.bodyMedium,
              decoration: InputDecoration(
                icon: Icon(Icons.search, color: Theme.of(context).iconTheme.color),
                hintText: 'Search',
                hintStyle: Theme.of(context).textTheme.bodyMedium,
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
        // Action Icons & Profile
        Row(
          children: [
            Icon(Icons.settings_outlined, color: Theme.of(context).iconTheme.color),
            const SizedBox(width: 16),
            Icon(Icons.notifications_outlined, color: Theme.of(context).iconTheme.color),
            const SizedBox(width: 20),
            Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  // Placeholder for a profile image
                  backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=a042581f4e29026704d'),
                ),
                const SizedBox(width: 10),
                Text(
                  'Hasica Wingelton',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black),
                ),
                const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
              ],
            )
          ],
        ),
      ],
    );
  }
}
