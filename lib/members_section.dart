
import 'package:flutter/material.dart';

class MembersSection extends StatelessWidget {
  const MembersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Members', style: Theme.of(context).textTheme.titleMedium),
            const Icon(Icons.arrow_forward_ios, size: 14),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 100, // Fixed height for the list
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              _buildMemberAvatar('Hasica', 'Admin', 'https://i.pravatar.cc/150?u=a042581f4e29026704d'),
              _buildMemberAvatar('Naziya', 'Full Access', 'https://i.pravatar.cc/150?u=a042581f4e29026704e'),
              _buildMemberAvatar('Riyon', 'Full Access', 'https://i.pravatar.cc/150?u=a042581f4e29026704f'),
              _buildMemberAvatar('Dad', 'Full Access', 'https://i.pravatar.cc/150?u=a042581f4e29026704a'),
              _buildMemberAvatar('Mom', 'Full Access', 'https://i.pravatar.cc/150?u=a042581f4e29026704b'),
            ],
          ),
        ),
      ],
    );
  }
}

class _buildMemberAvatar extends StatelessWidget {
  final String name;
  final String role;
  final String imageUrl;

  const _buildMemberAvatar(this.name, this.role, this.imageUrl);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(height: 8),
          Text(name, style: Theme.of(context).textTheme.bodyMedium),
          Text(role, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 10, color: Colors.white54)),
        ],
      ),
    );
  }
}

