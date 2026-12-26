import 'package:flutter/material.dart';

class ProduitPage extends StatefulWidget {
  final String titre;
  final num prix;
  final String image;
  final int stock;

  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
  });

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  int quantite = 1;

  @override
  Widget build(BuildContext context) {
    final total = quantite * widget.prix;

    return Scaffold(
      appBar: AppBar(title: const Text('Produit')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Image.network(
            widget.image,
            height: 250,
            webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
          ),
          Text(widget.titre, style: const TextStyle(fontSize: 24)),
          Text('${widget.prix} USD'),
          Text('Stock : ${widget.stock}'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () {
                  if (quantite > 1) {
                    setState(() => quantite--);
                  }
                },
              ),
              Text('$quantite', style: const TextStyle(fontSize: 22)),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  if (quantite < widget.stock) {
                    setState(() => quantite++);
                  }
                },
              ),
            ],
          ),
          Text('Total : ${total.toStringAsFixed(2)} USD',
              textAlign: TextAlign.center),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      '$quantite × ${widget.titre} ajouté(s) au panier'),
                ),
              );
            },
            child: const Text('Ajouter au panier'),
          ),
        ],
      ),
    );
  }
}