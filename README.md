🍕 Pizzeria App - Application Mobile Flutter

Ce projet a été développé dans le cadre des Travaux Dirigés (TD) du cours de Framework Mobile (Flutter) de l'EPSI/WIS (Année 2025-2026 SN2).

L'objectif principal est de maîtriser les fondamentaux de Flutter, de la gestion des widgets et de l'état local/global, jusqu'à l'intégration d'un Web Service (API REST).

🚀 Fonctionnalités Implémentées (TD1 à TD5)

L'application permet aux utilisateurs de :

Parcourir la liste des pizzas disponibles.

Visualiser le détail de chaque pizza.

Personnaliser la pizza (choix de la pâte, de la taille et de la sauce).

Calculer le prix total en temps réel en fonction des options.

Ajouter des pizzas configurées au panier.

Afficher le contenu du panier avec le calcul des totaux (HT, TVA, TTC).

Charger les données (pizzas et images) dynamiquement depuis un Web Service (API).

🛠️ Stack Technique

Framework : Flutter (Langage Dart)

Version Dart : 3.9.2+

Version Flutter : 3.35+

Gestion des Dépendances : Package http pour les requêtes API (TD5).

Source de Données : Web Service (simulé) en JSON (TD5).

📈 Progression des Travaux Dirigés

Voici un récapitulatif des objectifs et des concepts clés introduits à chaque étape du projet :

TD1 : Introduction et Structure de Base

Objectif : Création du projet et mise en place de la structure de navigation.

Concepts Clés :

MaterialApp, Scaffold, AppBar.

Utilisation des widgets de base (Container, Column, Row).

Gestion des assets (images locales).

TD2 : Affichage de la Liste des Pizzas

Objectif : Créer le modèle de données Pizza et afficher une liste statique.

Concepts Clés :

Création des classes Modèles (Pizza).

StatelessWidget et StatefulWidget (pour la page de détails future).

ListView.builder pour construire des listes performantes.

Mise en page complexe (Row, Column, Expanded, Card).

TD3 : Détail et Personnalisation

Objectif : Créer l'écran de détails, gérer les options et calculer le prix dynamique.

Concepts Clés :

Passage de paramètres via le constructeur.

Utilisation de DropdownButton pour les choix d'options.

Gestion de l'état local (setState) pour rafraîchir le prix total.

Utilisation de Getters (pizza.total) pour la logique de calcul.

TD4 : Le Panier (Gestion d'État Global)

Objectif : Implémenter l'objet Cart pour la gestion de l'état global et créer l'écran du panier.

Concepts Clés :

Stratégie de Passage par Paramètre pour l'état (panier).

Création du modèle Cart.

Callback (Function) pour forcer le rafraîchissement des widgets parents.

Affichage structuré des données de calcul (Table, TableRow) dans l'écran Panier.

TD5 : Intégration d'un Web Service (API)

Objectif : Remplacer les données statiques par une récupération asynchrone via HTTP.

Concepts Clés :

Asynchronisme : Utilisation des mots-clés async et await.

Factory Constructor : Pizza.fromJson pour désérialiser le JSON.

Gestion API : Création de la classe PizzaApi (utilisation du package http).

Affichage Asynchrone : Le widget FutureBuilder pour gérer les états de chargement (waiting, error, hasData).

Images Réseau : Remplacement de Image.asset par Image.netw
