

import 'package:flutter/material.dart';

void main() {
  runApp(const KolfeKeranioApp());
}

class KolfeKeranioApp extends StatelessWidget {
  const KolfeKeranioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ኮልፌ ቀራኒዮ ምክር ቤት',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF5F8F5),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF087A43),
        foregroundColor: Colors.white,
        title: const Text(
          'ኮልፌ ቀራኒዮ ምክር ቤት',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: const BoxDecoration(
                color: Color(0xFF087A43),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: const Column(
                children: [
                  Icon(Icons.mosque, size: 75, color: Colors.white),
                  SizedBox(height: 15),
                  Text(
                    'እንኳን ወደ ምክር ቤቱ በደህና መጡ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'የኮልፌ ቀራኒዮ እስልምና ጉዳዮች ምክር ቤት',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 1.15,
                children: const [
                  MenuCard(
                    icon: Icons.newspaper,
                    title: 'የምክር ቤቱ ዜና',
                  ),
                  MenuCard(
                    icon: Icons.mosque,
                    title: 'የመስጂዶች መረጃና ታሪክ',
                  ),
                  MenuCard(
                    icon: Icons.campaign,
                    title: 'ማስታወቂያዎች',
                  ),
                  MenuCard(
                    icon: Icons.info,
                    title: 'ስለ ምክር ቤቱ',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'ነስር ሚዲያ',
              style: TextStyle(
                color: Color(0xFF087A43),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 42, color: const Color(0xFF087A43)),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
