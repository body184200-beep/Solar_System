import 'package:faragh1/planet_screen.dart';
import 'package:flutter/material.dart';
import 'package:lit_starfield/lit_starfield.dart';

class SolarSystemScreen extends StatelessWidget {
  const SolarSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [
          LitStarfieldContainer(
            animated: true,
            number: 500,
            velocity: 0.8,
            depth: 0.9,
            scale: 4,
            starColor: Colors.white70,
            backgroundDecoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF030014),
                  Color(0xFF1A1A40),
                  Color(0xFF0D1033),
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
          ),


          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 40),

                const Text(
                  "🌌 Solar System",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      planetCard(context, "Earth", "🌍"),
                      planetCard(context, "Mars", "🔴"),
                      planetCard(context, "Jupiter", "🟠"),
                      planetCard(context, "Saturn", "🟡"),
                      planetCard(context, "Moon", "🌚"),
                      planetCard(context, "Sun", "🌞"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget planetCard(BuildContext context, String name, String emoji) {
    return Card(
      color: Colors.white10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Text(emoji, style: const TextStyle(fontSize: 36)),
        title: Text(
          name,
          style: const TextStyle(fontSize: 22, color: Colors.white),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlanetDetailScreen (name: name),
            ),
          );
        },
      ),
    );
  }
}
