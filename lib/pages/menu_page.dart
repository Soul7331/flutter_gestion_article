import 'package:flutter/material.dart';
import 'package:flutter_app_gestion_article/pages/accueil_page.dart';
import 'package:flutter_app_gestion_article/pages/ajout_article_page.dart';
import 'package:flutter_app_gestion_article/pages/infos_page.dart';
import 'package:flutter_app_gestion_article/pages/liste_article_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  MenuPageState createState() => MenuPageState();
}

class MenuPageState extends State<MenuPage> {
  List<Widget> pages = [
    const AccueilPage(),
    AjoutArticlePage(),
    ListeArticlePage(),
    const InfosPage(),
  ];

  int indexPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[indexPage],
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.add), label: 'Ajouter'),
          NavigationDestination(icon: Icon(Icons.list), label: 'Liste'),
          NavigationDestination(icon: Icon(Icons.info), label: 'Infos'),
        ],
        onDestinationSelected: (int index) {
          setState(() {
            indexPage = index;
          });
        },
      ), // NavigationBar
    ); // Scaffold
  }
}