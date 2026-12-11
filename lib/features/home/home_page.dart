
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color purple = Color(0xFF9147FF);
  static const Color background = Color(0xFF100B1B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        title: const Text(
          'Ador Live',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none,
                color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to Ador Live',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Meet new friends and enjoy live conversations.',
              style: TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 22),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF9147FF),
                    Color(0xFF5420A8),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.mic,
                    size: 42,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Join Live Voice Rooms',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Talk, listen and make new friends.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: purple,
                    ),
                    child: const Text('Explore Rooms'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),
            const Text(
              'Discover',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _CategoryChip(label: 'All'),
                _CategoryChip(label: 'South Asia'),
                _CategoryChip(label: 'Southeast Asia'),
                _CategoryChip(label: 'Middle East'),
                _CategoryChip(label: 'Europe'),
                _CategoryChip(label: 'Others'),
              ],
            ),

            const SizedBox(height: 28),
            const Text(
              'Live Rooms',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            const _RoomCard(
              title: 'Friendly Voice Chat',
              host: 'Ador Host',
              members: '128',
            ),
            const _RoomCard(
              title: 'Music & Friendship',
              host: 'Music Star',
              members: '86',
            ),
            const _RoomCard(
              title: 'Open Talk Room',
              host: 'Voice Star',
              members: '54',
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1B1428),
        selectedItemColor: purple,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Discover',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Message',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;

  const _CategoryChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: const Color(0xFF281C3A),
      labelStyle: const TextStyle(color: Colors.white),
      side: BorderSide.none,
    );
  }
}

class _RoomCard extends StatelessWidget {
  final String title;
  final String host;
  final String members;

  const _RoomCard({
    required this.title,
    required this.host,
    required this.members,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF21182F),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundColor: Color(0xFF9147FF),
            child: Icon(Icons.graphic_eq, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  host,
                  style: const TextStyle(color: Colors.white60),
                ),
              ],
            ),
          ),
          const Icon(Icons.people, size: 17, color: Colors.white60),
          const SizedBox(width: 5),
          Text(members),
        ],
      ),
    );
  }
}
