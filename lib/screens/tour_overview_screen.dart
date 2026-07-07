import 'package:flutter/material.dart';

class TourOverviewScreen extends StatelessWidget {
  const TourOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0E1419),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              _header(),

              const SizedBox(height: 25),

              Expanded(
                child: Row(
                  children: [
                    Expanded(flex: 3, child: _tourHero()),

                    const SizedBox(width: 20),

                    Expanded(flex: 4, child: _glassCard("FIXTURE MAP")),

                    const SizedBox(width: 20),

                    Expanded(flex: 3, child: _glassCard("CURRENT TEST")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xff1A2330),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),

      child: Row(
        children: [
          const Icon(Icons.public, color: Color(0xff22D3EE), size: 34),

          const SizedBox(width: 15),

          const Expanded(
            child: Text(
              "INDIA TOUR OF ENGLAND 2026 • 5 TEST SERIES • INDIA 2-1",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange),
            ),

            child: const Text(
              "TEST 3 • DAY 2 LIVE",
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _glassCard(String title) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff1A2330),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Expanded(
            child: Center(
              child: Text(
                "Coming Next",
                style: TextStyle(color: Colors.white54, fontSize: 22),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
