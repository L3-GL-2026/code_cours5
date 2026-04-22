import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/etudiant_service.dart';

class ProfilPage extends StatelessWidget {
  final Etudiant etudiant;
  final EtudiantService service;

  const ProfilPage({
    super.key,
    required this.etudiant,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    final moyenne = service.moyenne(etudiant);
    final statut = service.statut(etudiant);
    final mention = service.mention(etudiant);

    return Scaffold(
      appBar: AppBar(
        title: Text("Profil de ${etudiant.nom}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  etudiant.nom,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text("Notes : ${etudiant.notes.join(', ')}"),
                const SizedBox(height: 8),
                Text("Moyenne : ${moyenne.toStringAsFixed(2)}"),
                const SizedBox(height: 8),
                Text("Statut : $statut"),
                const SizedBox(height: 8),
                Text("Mention : $mention"),
                const SizedBox(height: 24),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Retour"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}