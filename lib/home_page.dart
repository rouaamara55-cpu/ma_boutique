import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'my_drawer.dart';
import 'produits_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String nom = '';

  @override
  void initState() {
    super.initState();
    chargerNom();
  }

  Future<void> chargerNom() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nom = prefs.getString('nom') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Boutique')),
      drawer: MyDrawer(nom: nom),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bonjour, $nom !', style: const TextStyle(fontSize: 26)),
            const Text('Découvrez nos produits'),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ProduitsPage()));
              },
              child: const Text('Voir les produits'),
            ),
          ],
        ),
      ),
    );
  }
}