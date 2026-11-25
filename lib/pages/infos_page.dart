
import 'package:flutter/material.dart';

class InfosPage extends StatelessWidget {
  const InfosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,

        title: const Text(
          'Informations',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(
              Icons.info_outline_rounded,
              size: 28,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Présentation de l'application

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),

              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(25),
              ),

              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: const Color(0xFF4F46E5),
                      borderRadius: BorderRadius.circular(22),
                    ),

                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      size: 65,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Gestion des articles',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Votre inventaire intelligent',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFFC7D2FE),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFF334155),
                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: const Text(
                      'Version 1.0.0',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Description de l'application

            const Text(
              'À propos',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: const Text(
                'Une application simple et moderne '
                'permettant d’ajouter, de consulter, '
                'de modifier et de supprimer vos articles.',

                style: TextStyle(
                  fontSize: 17,
                  height: 1.5,
                  color: Color(0xFF475569),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Informations techniques',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              color: Colors.white,
              elevation: 1,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),

              child: const Column(
                children: [

                  ListTile(
                    leading: Icon(
                      Icons.code_rounded,
                      size: 35,
                      color: Color(0xFF4F46E5),
                    ),

                    title: Text(
                      'Technologie',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text('Flutter & Dart'),
                  ),

                  Divider(indent: 20, endIndent: 20),

                  ListTile(
                    leading: Icon(
                      Icons.school_outlined,
                      size: 35,
                      color: Color(0xFF059669),
                    ),

                    title: Text(
                      'Établissement',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text('Collège Boréal'),
                  ),

                  Divider(indent: 20, endIndent: 20),

                  ListTile(
                    leading: Icon(
                      Icons.person_outline_rounded,
                      size: 35,
                      color: Color(0xFF4F46E5),
                    ),

                    title: Text(
                      'Développeur',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text('Souleymane Koné'),
                  ),

                  Divider(indent: 20, endIndent: 20),

                  ListTile(
                    leading: Icon(
                      Icons.calendar_month_outlined,
                      size: 35,
                      color: Color(0xFFD97706),
                    ),

                    title: Text(
                      'Année',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text('2026'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Center(
              child: Text(
                'Développée avec Flutter • 2026',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF64748B),
                ),
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
