import 'package:flutter_test/flutter_test.dart';

void main() {
  group('My Test Group', () {
    test('My Test Case', () {
      final result = 2 + 2;
      expect(result, equals(4));
    });
  });
}

/*

3. Architecture fonctionnelle de MoveGui Admin

Je propose cette organisation du menu :

Tableau de bord
Vue d'ensemble
Statistiques et rapports
Marketplace
Établissements
Catégories d'établissements
Services
Catalogues
Opérations
Commandes
Livraisons
Livreurs
Utilisateurs
Clients
Utilisateurs administratifs
Rôles et permissions
Finances
Paiements
Transactions
Revenus
Configuration
Paramètres généraux
Paramètres de livraison
Notifications

Cette organisation constitue notre cible fonctionnelle. Nous n'avons pas besoin de développer tous les modules immédiatement.

 */
