# 📅 Plateforme de Gestion d'Événements

Une solution web moderne et intuitive pour la création, la gestion et la promotion d'événements. Conçue avec une architecture PHP native robuste et une interface utilisateur soignée au design "Glassmorphism".

![Status](https://img.shields.io/badge/Status-Active-success)
![PHP](https://img.shields.io/badge/PHP-8.0%2B-777BB4)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5-7952B3)

## 📋 Description

Ce projet est une plateforme SaaS (Software as a Service) simplifiée permettant à des administrateurs de gérer un catalogue d'événements et à des utilisateurs de s'y inscrire. L'accent est mis sur l'expérience utilisateur (UX) avec une interface fluide et responsive, et sur la fiabilité des fonctionnalités transactionnelles (billetterie, notifications).

## ✨ Fonctionnalités Clés

### 👤 Pour les Utilisateurs

- **Authentification Sécurisée** : Inscription, connexion, et récupération de mot de passe.
- **Catalogue d'Événements** : Recherche, filtrage par catégorie, et vues détaillées.
- **Billetterie** : Inscription aux événements, génération de **e-billets PDF**.
- **Espace Personnel** : Gestion du profil, historique des inscriptions, et sécurité (historique de connexion).

### 🛡️ Pour les Administrateurs

- **Tableau de Bord (Dashboard)** : Vue d'ensemble avec statistiques clés et graphiques.
- **Gestion CRUD** : Création, modification et suppression d'événements, catégories et utilisateurs.
- **Suivi des Inscriptions** : Liste des participants par événement.
- **Notifications** : Système d'alerte pour les nouvelles créations ou modifications.

## 🛠 Stack Technique

- **Backend** : PHP 8 (Native / MVC Architecture), MySQL (PDO).
- **Frontend** : HTML5, CSS3 (Custom Glass Theme), JavaScript (Vanilla).
- **Framework CSS** : Bootstrap 5.
- **Librairies** :
  - `Chart.js` : Visualisation des données (Dashboard).
  - `Sendinblue/Brevo` : Service d'envoi d'emails transactionnels.
  - `FPDF` : Génération de tickets PDF.
  - `QRCode.js` : Génération de QR Codes.

## 🚀 Installation

### Prérequis

- PHP >= 8.0
- Composer
- Serveur Web (Apache/Nginx) ou XAMPP/WAMP
- MySQL

### Étapes

1.  **Cloner le dépôt**

    ```bash
    git clone https://github.com/votre-username/projet_event.git
    cd projet_event
    ```

2.  **Installer les dépendances**

    ```bash
    composer install
    ```

3.  **Configuration Base de Données**

    - **Important** : Vous devez configurer et importer la base de données sur votre machine locale (PC).
    - Créer une base de données MySQL.
    - Importer le fichier SQL pour initialiser la structure et les données.
    - Configurer le fichier `.env` ou `config/db.php` avec vos accès locaux.

4.  **Lancer le projet**
    - Via un serveur local (ex: `php -S localhost:8000 -t public`) ou en plaçant le dossier dans `htdocs`.

## 🔮 Roadmap & Évolutions

Des fonctionnalités avancées sont envisagées pour les futures versions :

- **💳 Paiements en ligne** : Intégration de Stripe/PayPal pour la billetterie payante.
- **🌍 Internationalisation** : Support multi-langues.
- **📱 API Mobile** : Création d'une API REST pour applications natives.
- **📊 Business Intelligence** : Statistiques avancées (taux de conversion, heatmaps).
- **🔐 Sécurité Avancée** : Double authentification (2FA) et logs d'audit détaillés.

## 👥 Auteurs

- **MohoAmer Akram** -
- \*_Bensat Saif Mohammed_

---

_Projet réalisé dans le cadre d'un développement universitaire/personnel._
