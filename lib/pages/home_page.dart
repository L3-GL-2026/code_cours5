import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/etudiant_service.dart';
import '../widgets/etudiant_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final EtudiantService service = EtudiantService();

  final List<Etudiant> etudiants = [
    Etudiant(nom: "Awa Diallo", notes: [12, 14, 16]),
    Etudiant(nom: "Mamadou Kasse", notes: [8, 9, 11]),
    Etudiant(nom: "Fatou Ngom", notes: [17, 15, 18]),
  ];

  void ajouterEtudiant() {
    try {
      final nouvelEtudiant = Etudiant(
        nom: "Nouvel étudiant ${etudiants.length + 1}",
        notes: [10, 12, 14],
      );

      service.valider(nouvelEtudiant);

      setState(() {
        etudiants.add(nouvelEtudiant);
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Erreur : ${e.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void ajouterEtudiantInvalide() {
    try {
      final etudiantInvalide = Etudiant(
        nom: "",
        notes: [25, -3],
      );

      service.valider(etudiantInvalide);

      setState(() {
        etudiants.add(etudiantInvalide);
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Erreur : ${e.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des étudiants"),
      ),
      body: etudiants.isEmpty
          ? const Center(
        child: Text("Aucun étudiant disponible."),
      )
          : ListView.builder(
        itemCount: etudiants.length,
        itemBuilder: (context, index) {
          return EtudiantCard(
            etudiant: etudiants[index],
            service: service,
          );
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "ajout_valide",
            onPressed: ajouterEtudiant,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: "ajout_invalide",
            backgroundColor: Colors.red,
            onPressed: ajouterEtudiantInvalide,
            child: const Icon(Icons.error),
          ),
        ],
      ),
    );
  }
}