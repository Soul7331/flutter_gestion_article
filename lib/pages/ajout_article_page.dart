
import 'package:flutter/material.dart';
import 'liste_article_page.dart';

class AjoutArticlePage extends StatefulWidget {
  const AjoutArticlePage({super.key});

  @override
  State<AjoutArticlePage> createState() =>
      _AjoutArticlePageState();
}

class _AjoutArticlePageState extends State<AjoutArticlePage> {
  final nomController = TextEditingController();
  final quantiteController = TextEditingController();
  final prixController = TextEditingController();

  void ajouterArticle() {
    String nom = nomController.text.trim();
    int? quantite = int.tryParse(quantiteController.text);
    double? prix = double.tryParse(
      prixController.text.replaceAll(',', '.'),
    );

    if (nom.isEmpty ||
        quantite == null ||
        quantite < 0 ||
        prix == null ||
        !prix.isFinite ||
        prix < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez remplir correctement les champs'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    articles.add({
      'nom': nom,
      'quantite': quantite,
      'prix': prix,
    });

    nomController.clear();
    quantiteController.clear();
    prixController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Article ajouté avec succès !'),
        backgroundColor: Color(0xFF059669),
      ),
    );
  }

  @override
  void dispose() {
    nomController.dispose();
    quantiteController.dispose();
    prixController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        title: const Text(
          'Nouvel article',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const Icon(
              Icons.add_shopping_cart_rounded,
              size: 90,
              color: Color(0xFF4F46E5),
            ),

            const SizedBox(height: 20),

            const Text(
              'Ajouter un article',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Complétez les informations ci-dessous',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF64748B),
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: nomController,
              decoration: InputDecoration(
                labelText: 'Nom de l’article',
                prefixIcon: const Icon(
                  Icons.shopping_bag_outlined,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: quantiteController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Quantité',
                prefixIcon: const Icon(
                  Icons.inventory_2_outlined,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: prixController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Prix',
                prefixIcon: const Icon(
                  Icons.payments_outlined,
                ),
                suffixText: '\$',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: ajouterArticle,

                icon: const Icon(
                  Icons.add_circle_outline_rounded,
                ),

                label: const Text(
                  'Enregistrer',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F46E5),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
