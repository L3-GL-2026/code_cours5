import '../models/etudiant.dart';

class EtudiantService {
  void valider(Etudiant e) {
    if (e.nom.trim().isEmpty) {
      throw Exception("Le nom de l'étudiant est vide.");
    }

    if (e.notes.isEmpty) {
      throw Exception("Aucune note fournie.");
    }

    for (final note in e.notes) {
      if (note < 0 || note > 20) {
        throw Exception("Note invalide : $note. Une note doit être entre 0 et 20.");
      }
    }
  }

  double moyenne(Etudiant e) {
    valider(e);
    final somme = e.notes.reduce((a, b) => a + b);
    return somme / e.notes.length;
  }

  String statut(Etudiant e) {
    return moyenne(e) >= 10 ? "Admis" : "Ajourné";
  }

  String mention(Etudiant e) {
    final m = moyenne(e);

    if (m >= 16) return "Très bien";
    if (m >= 14) return "Bien";
    if (m >= 12) return "Assez bien";
    if (m >= 10) return "Passable";
    return "Insuffisant";
  }
}