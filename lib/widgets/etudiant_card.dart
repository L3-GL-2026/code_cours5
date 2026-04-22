import 'package:code_cours5/widgets/profil_page.dart';
import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/etudiant_service.dart';


class EtudiantCard extends StatelessWidget {
  final Etudiant etudiant;
  final EtudiantService service;

  const EtudiantCard({
    super.key,
    required this.etudiant,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    final moyenne = service.moyenne(etudiant);
    final statut = service.statut(etudiant);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: statut == "Admis" ? Colors.green : Colors.red,
          child: Text(
            etudiant.nom.isNotEmpty ? etudiant.nom[0].toUpperCase() : "?",
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text(etudiant.nom),
        subtitle: Text("Moyenne : ${moyenne.toStringAsFixed(2)}"),
        trailing: Text(
          statut,
          style: TextStyle(
            color: statut == "Admis" ? Colors.green : Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProfilPage(
                etudiant: etudiant,
                service: service,
              ),
            ),
          );
        },
      ),
    );
  }
}