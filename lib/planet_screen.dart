import 'package:flutter/material.dart';

class PlanetDetailScreen extends StatelessWidget {
  final String name;
  const PlanetDetailScreen({required this.name, super.key});

  @override
  Widget build(BuildContext context) {

    Map<String, Map<String, dynamic>> info = {
      "Moon": {
        "arabic": "القمر",
        "distance": "384,000 km (average from Earth)",
        "size": "3,476 km diameter",
        "moons": "لا يوجد (تابع للأرض)",
        "gravity": "1.62 m/s²",
        "orbital_period": "27.3 days",
        "temperature": "-173°C to 127°C",
        "desc": "القمر هو القمر الطبيعي الوحيد للأرض ويكمل دورة كاملة حولها كل حوالي 27 يومًا.",
        "image": "assets-/moon.jpg",
      },
      "Earth": {
        "arabic": "الأرض",
        "distance": "149.7 million km",
        "size": "12,756 km diameter",
        "moons": "1",
        "gravity": "9.807 m/s²",
        "orbital_period": "365.25 days",
        "temperature": "-88°C to 58°C",
        "desc": "الكوكب الذي نعيش عليه، يحتوي على مياه وحياة متنوعة.",
        "image": "assets-/earth.jpeg",
      },
      "Mars": {
        "arabic": "المريخ",
        "distance": "227.9 million km",
        "size": "6,792 km diameter",
        "moons": "2 (فوبوس وديموس)",
        "gravity": "3.721 m/s²",
        "orbital_period": "687 days",
        "temperature": "-125°C to 20°C",
        "desc": "المريخ هو الكوكب الأحمر، يشتهر بالغبار الأحمر وصخوره الغنية بالحديد.",
        "image": "assets-/mars-v2.jpg",
      },
      "Jupiter": {
        "arabic": "المشتري",
        "distance": "778 million km",
        "size": "142,984 km diameter",
        "moons": "79 confirmed",
        "gravity": "24.79 m/s²",
        "orbital_period": "12 years",
        "temperature": "-108°C",
        "desc": "أكبر كوكب في النظام الشمسي، معروف بعواصفه العنيفة مثل البقعة الحمراء الكبرى.",
        "image": "assets-/jupiter.jpg",
      },
      "Saturn": {
        "arabic": "زحل",
        "distance": "1.4 billion km",
        "size": "120,536 km diameter",
        "moons": "83 confirmed",
        "gravity": "10.44 m/s²",
        "orbital_period": "29.5 years",
        "temperature": "-139°C",
        "desc": "زحل معروف بحلقاته الجميلة والمكونة من جليد وصخور.",
        "image": "assets-/saturn.jpg",
      },
      "Sun": {
        "arabic": "الشمس",
        "distance": "Center of Solar System",
        "size": "1.39 million km diameter",
        "moons": "لا يوجد",
        "gravity": "274 m/s²",
        "orbital_period": "نجم مستقر",
        "temperature": "5,500°C (surface)",
        "desc": "الشمس هي النجم في مركز النظام الشمسي، مصدر الطاقة الأساسي للحياة على الأرض.",
        "image": "assets-/sun.jpg",
      },
    };

    final planet = info[name];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("${planet?['arabic'] ?? name}"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0A0213), Color(0xFF23074B)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              if (planet?['image'] != null)
                Container(
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black54,
                        blurRadius: 12,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      planet!['image'],
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

              Text(
                planet?['arabic'] ?? name,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              infoCard("Distance from Sun", planet?['distance'] ?? ""),
              infoCard("Size", planet?['size'] ?? ""),
              infoCard("Moons", planet?['moons'] ?? ""),
              infoCard("Gravity", planet?['gravity'] ?? ""),
              infoCard("Orbital Period", planet?['orbital_period'] ?? ""),
              infoCard("Temperature", planet?['temperature'] ?? ""),

              const SizedBox(height: 18),

              Text(
                planet?['desc'] ?? "",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 19,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoCard(String label, String value) {
    return Card(
      color: Colors.deepPurple.shade900.withOpacity(0.7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        title: Text(
          label,
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}