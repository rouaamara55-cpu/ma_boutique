import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'api.dart';
import 'produit_page.dart';

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> produits;

  @override
  void initState() {
    super.initState();
    produits = chargerProduits();
  }

  Future<void> recharger() async {
    final nouveaux = chargerProduits();
    setState(() {
      produits = nouveaux;
    });
    await nouveaux;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: FutureBuilder<List<dynamic>>(
        future: produits,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Erreur de chargement'));
          }

          final liste = snapshot.data!;
          return ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {PointerDeviceKind.mouse, PointerDeviceKind.touch},
            ),
            child: RefreshIndicator(
              onRefresh: recharger,
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: liste.length,
                itemBuilder: (context, index) {
                  final produit = liste[index];
                  return Card(
                    child: ListTile(
                      leading: Image.network(
                        produit['thumbnail'],
                        width: 56,
                        webHtmlElementStrategy:
                            WebHtmlElementStrategy.fallback,
                      ),
                      title: Text(produit['title']),
                      subtitle: Text('${produit['price']} USD'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: Colors.amber),
                          Text('${produit['rating']}'),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProduitPage(
                              titre: produit['title'],
                              prix: produit['price'],
                              image: produit['thumbnail'],
                              stock: produit['stock'],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}