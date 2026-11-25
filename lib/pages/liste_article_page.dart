
import 'package:flutter/material.dart';

List<Map<String, dynamic>> articles = [];

class ListeArticlePage extends StatefulWidget {
  const ListeArticlePage({super.key});

  @override
  State<ListeArticlePage> createState() =>
      _ListeArticlePageState();
}

class _ListeArticlePageState extends State<ListeArticlePage> {

  // Modification d'un article
  void modifierArticle(int index) {
    String nom = articles[index]['nom'];
    String quantite = articles[index]['quantite'].toString();
    String prix = articles[index]['prix'].toString();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,

          title: const Text(
            'Modifier l’article',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: nom,
                  onChanged: (value) {
                    nom = value;
                  },
                  decoration: InputDecoration(
                    labelText: 'Nom',
                    prefixIcon: const Icon(
                      Icons.shopping_bag_outlined,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextFormField(
                  initialValue: quantite,
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    quantite = value;
                  },
                  decoration: InputDecoration(
                    labelText: 'Quantité',
                    prefixIcon: const Icon(
                      Icons.inventory_2_outlined,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextFormField(
                  initialValue: prix,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (value) {
                    prix = value;
                  },
                  decoration: InputDecoration(
                    labelText: 'Prix',
                    prefixIcon: const Icon(
                      Icons.payments_outlined,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Annuler'),
            ),

            ElevatedButton.icon(
              icon: const Icon(Icons.save_rounded),

              label: const Text('Enregistrer'),

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
              ),

              onPressed: () {
                int? nouvelleQuantite = int.tryParse(quantite);
                double? nouveauPrix = double.tryParse(
                  prix.replaceAll(',', '.'),
                );

                if (nom.trim().isEmpty ||
                    nouvelleQuantite == null ||
                    nouvelleQuantite < 0 ||
                    nouveauPrix == null ||
                    !nouveauPrix.isFinite ||
                    nouveauPrix < 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Informations invalides'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                setState(() {
                  articles[index] = {
                    'nom': nom.trim(),
                    'quantite': nouvelleQuantite,
                    'prix': nouveauPrix,
                  };
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Article modifié avec succès !'),
                    backgroundColor: Color(0xFF059669),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  // Suppression d'un article
  void supprimerArticle(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.delete_outline_rounded,
            color: Color(0xFFDC2626),
            size: 45,
          ),

          title: const Text('Supprimer l’article'),

          content: Text(
            'Voulez-vous supprimer ${articles[index]['nom']} ?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Annuler'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDC2626),
                foregroundColor: Colors.white,
              ),

              onPressed: () {
                setState(() {
                  articles.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Article supprimé avec succès !'),
                    backgroundColor: Color(0xFFDC2626),
                  ),
                );
              },

              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,

        title: const Text(
          'Mes articles',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: articles.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 100,
                    color: Color(0xFF94A3B8),
                  ),

                  SizedBox(height: 20),

                  Text(
                    'Aucun article enregistré',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF475569),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Ajoutez votre premier article',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            )

          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: articles.length,

              itemBuilder: (context, index) {
                final article = articles[index];

                return Card(
                  color: Colors.white,
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 15),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                    ),

                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF2FF),
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Icon(
                          Icons.inventory_2_outlined,
                          color: Color(0xFF4F46E5),
                          size: 28,
                        ),
                      ),

                      title: Text(
                        article['nom'],
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),

                          Text(
                            'Quantité : ${article['quantite']}',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Color(0xFF64748B),
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            '${article['prix'].toStringAsFixed(2)} \$',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF059669),
                            ),
                          ),
                        ],
                      ),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Modifier',
                            icon: const Icon(
                              Icons.edit_note_rounded,
                              color: Color(0xFF4F46E5),
                              size: 30,
                            ),
                            onPressed: () {
                              modifierArticle(index);
                            },
                          ),

                          IconButton(
                            tooltip: 'Supprimer',
                            icon: const Icon(
                              Icons.delete_outline_rounded,
                              color: Color(0xFFDC2626),
                              size: 27,
                            ),
                            onPressed: () {
                              supprimerArticle(index);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
