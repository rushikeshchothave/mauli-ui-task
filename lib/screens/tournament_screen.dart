import 'package:flutter/material.dart';

class TournamentScreen extends StatelessWidget {
  const TournamentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0E1419),
      body: SafeArea(
        child: Row(
          children: [
            // Left Menu
            Container(
              width: 90,
              color: const Color(0xff17212B),
              child: Column(
                children: const [
                  SizedBox(height: 30),
                  Icon(Icons.shield, color: Colors.cyan, size: 40),
                  SizedBox(height: 40),
                  MenuItem(Icons.home, "HOME"),
                  MenuItem(Icons.groups, "TEAM"),
                  MenuItem(Icons.person, "SQUAD"),
                  MenuItem(Icons.swap_horiz, "TRANSFER"),
                  MenuItem(Icons.account_tree, "BRACKET", true),
                  MenuItem(Icons.assignment, "STRATEGY"),
                  MenuItem(Icons.live_tv, "LIVE"),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Bar
                    Row(
                      children: [
                        const CircleAvatar(radius: 18),
                        const SizedBox(width: 10),
                        const Text(
                          "Captain R. Sharma",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                        const Spacer(),

                        Text(
                          "Rank 15",
                          style: TextStyle(color: Colors.grey[300]),
                        ),

                        const SizedBox(width: 25),

                        Text(
                          "Points 4520",
                          style: TextStyle(color: Colors.grey[300]),
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    const Text(
                      "THE LEGENDS CRICKET CUP - TOURNAMENT BRACKET",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "PLAY-OFFS PHASE",
                      style: TextStyle(
                        color: Colors.cyan.shade300,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 40),

                    Expanded(
                      child: Center(
                        child: Text(
                          "Bracket Cards Coming Next",
                          style: TextStyle(color: Colors.white70, fontSize: 28),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool active;

  const MenuItem(this.icon, this.text, [this.active = false, super.key]);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: active ? Colors.cyan.withOpacity(.15) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Column(
        children: [
          Icon(icon, color: active ? Colors.cyan : Colors.white70),
          const SizedBox(height: 6),
          Text(
            text,
            style: TextStyle(
              color: active ? Colors.cyan : Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
