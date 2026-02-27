import 'dart:io';

class Conversion {
  // Table de correspondance pour Arabe => Romain
  static const Map<int, String> arabicToRomanMap = {
    1000: 'M',
    900: 'CM',
    500: 'D',
    400: 'CD',
    100: 'C',
    90: 'XC',
    50: 'L',
    40: 'XL',
    10: 'X',
    9: 'IX',
    5: 'V',
    4: 'IV',
    1: 'I',
  };
  // Valeurs individuelles pour Romain => Arabe
  static const Map<String, int> romanValues = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };

  /// Convertir un nombre Arabe  en Romain
  String toRoman(int nombre) {
    if (nombre <= 0 || nombre > 3999)
      return "Erreur : nombre hors limite (1-3999)";
    String resultat = "";
    int remaining = nombre;

    arabicToRomanMap.forEach((value, Symbol) {
      while (remaining >= value) {
        resultat += Symbol;
        remaining -= nombre;
      }
    });
    return resultat;
  }

  /// Convertit un chiffre romain en arabe
  int toArabic(String roman) {
    int total = 0;
    roman = roman.toUpperCase().trim();

    for (int i = 0; i < roman.length; i++) {
      int? currentVal = romanValues[roman[i]];

      if (currentVal == null) {
        throw FormatException("Caractere '${roman[i]}' invalide.");
      }

      if (i + 1 < roman.length) {
        int nextVal = romanValues[roman[i + 1]] ?? 0;
        //logique de sousrtraction (ex: IV = 5-1)
        if (currentVal < nextVal) {
          total -= currentVal;
        } else {
          total += currentVal;
        }
      } else {
        total += currentVal;
      }
    }
    return total;
  }
}

void main() {
  final converter = Conversion();

  print("=== CONVERTISSEUR ROMAIN <-> ARABE ===");
  print("1. Arabe vers Romain ");
  print("2. Romain vers Arabe");
  stdout.write("votre choix (1 ou 2) : ");
  String? choice = stdin.readLineSync();
  if (choice == "1") {
    stdout.write("Entrez nombre entier : ");
    int? input = int.tryParse(stdin.readLineSync() ?? "");
    if (input != null) {
      print("resultat : ${converter.toRoman(input)}");
    } else {
      print("Entree invalide");
    }
  } else if (choice == "2") {
    stdout.write("Entrez un chiffre romain (ex: XIV) : ");
    String input = stdin.readLineSync() ?? "";
    try {
      print("Resultat : ${converter.toArabic(input)}");
    } catch (e) {
      print("Erreur : chiffre romainmal forme.");
    }
  } else {
    print("Choix non reconu.");
  }
}
