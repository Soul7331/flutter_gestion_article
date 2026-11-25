import 'package:flutter/material.dart';

class ListeArticlePage extends StatefulWidget {
  const ListeArticlePage({super.key});

  @override
  State<ListeArticlePage> createState() =>
      _ListeArticlePageState();
}

class _ListeArticlePageState extends State<ListeArticlePage> {
  List<String> articles = [
    'Ordinateur',
    'Téléphone',
    'Casque Bluetooth',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: const Text(
          'Liste des articles',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: articles.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(
                articles[index],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading: const Icon(
                Icons.shopping_bag_outlined,
                color: Colors.indigo,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.edit,
                      color: Colors.blue,
                    ),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      setState(() {
                        articles.removeAt(index);
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}