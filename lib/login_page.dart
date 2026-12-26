import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nomController = TextEditingController();
  final passController = TextEditingController();

  Future<void> seConnecter() async {
    if (nomController.text.isEmpty || passController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Remplissez tous les champs')),
      );
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('connecte', true);
      await prefs.setString('nom', nomController.text);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connexion')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Image.asset('assets/logo.png', height: 120),
          const Text('Ma Boutique',
              textAlign: TextAlign.center, style: TextStyle(fontSize: 28)),
          const Text('Connectez-vous pour continuer',
              textAlign: TextAlign.center),
          TextField(
            controller: nomController,
            decoration: const InputDecoration(labelText: "Nom d'utilisateur"),
          ),
          TextField(
            controller: passController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Mot de passe'),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: seConnecter,
            child: const Text('Se connecter'),
          ),
        ],
      ),
    );
  }
}