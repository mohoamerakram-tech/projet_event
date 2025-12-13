# 2. Analyse et Conception

Ce chapitre détaille l'analyse approfondie des besoins du projet ainsi que les choix de conception technique et fonctionnelle qui ont guidé le développement de la plateforme de gestion d'événements.

## 2.1. Analyse des besoins et spécifications

Cette section formalise les attentes du système à travers une liste exhaustive des fonctionnalités et des contraintes techniques.

### Besoins Fonctionnels

Le système doit permettre de gérer l'intégralité du cycle de vie d'un événement, de sa création à sa clôture, en passant par la gestion des participants. Voici la liste détaillée des fonctionnalités identifiées :

**Authentification et Sécurité**

1.  Inscription des utilisateurs (Participants) avec validation des données.
2.  Connexion sécurisée avec vérification des identifiants (email/mot de passe).
3.  Hachage des mots de passe (BCrypt) pour garantir la confidentialité.
4.  Gestion des sessions utilisateurs (timeout, régénération d'ID).
5.  Protection contre les attaques par force brute (Rate Limiting).
6.  Réinitialisation de mot de passe par token sécurisé (email).
7.  Déconnexion sécurisée.
8.  Redirection automatique selon le rôle (Admin vs User) après connexion.

**Gestion des Événements (Back-office & Front-office)** 9. Création d'un nouvel événement (Titre, Description, Date, Heure, Lieu, Capacité, Image, Catégorie). 10. Modification des informations d'un événement existant. 11. Suppression d'un événement (avec confirmation). 12. Affichage de la liste des événements (Vue Admin et Vue Publique). 13. Filtrage dynamique des événements (par catégorie, date, mot-clé). 14. Pagination des résultats pour optimiser l'affichage. 15. Gestion des catégories d'événements (CRUD : Ajout, Modification, Suppression). 16. Upload et redimensionnement/optimisation des images d'événements.

**Expérience Utilisateur (Participant)** 17. Consultation détaillée d'un événement. 18. Inscription à un événement (vérification des places disponibles). 19. Annulation d'une inscription par l'utilisateur. 20. Ajout d'événements aux "Favoris" pour un accès rapide. 21. Consultation de la liste "Mes Événements" (Inscrits et Passés). 22. Génération de tickets PDF pour les événements inscrits. 23. Affichage d'un QR Code unique sur le ticket. 24. Mise à jour du profil utilisateur (Avatar, Nom, Prénom, Bio).

**Administration et Dashboard** 25. Tableau de bord centralisé avec statistiques clés (KPIs). 26. Visualisation graphique des données (Chart.js : Inscriptions par jour, Répartition par catégorie). 27. Gestion de la liste complète des utilisateurs inscrits par événement. 28. Export de la liste des participants (PDF/CSV). 29. Validation/Suppression manuelle d'un participant par l'admin. 30. Recherche globale (Utilisateurs, Événements) dans le back-office.

**Notifications et Communication** 31. Système de notifications en temps réel (Header). 32. Notifications de confirmation d'inscription. 33. Notifications de rappel (J-1 avant l'événement). 34. Notifications système pour l'administrateur (Nouvel utilisateur, Nouvelle inscription). 35. Marquage des notifications comme "lues" (individuel ou "tout marquer").

**Transverse** 36. Interface Responsive Design (Mobile First). 37. Pages d'erreurs personnalisées (404, 500, Accès refusé). 38. Logs d'activité pour les actions critiques (Audit Trail).

---

### Besoins Non-Fonctionnels

Pour garantir la qualité et la pérennité de l'application, les contraintes suivantes ont été respectées :

- **Sécurité** : Protection contre les failles OWASP Top 10 (Injections SQL via PDO, XSS via `htmlspecialchars`, CSRF tokens, Session Fixation).
- **Performance** : Temps de chargement optimisé (< 2s), indexation des bases de données sur les clés étrangères et champs de recherche, minification des assets.
- **Expérience Utilisateur (UX)** : Interface intuitive ("Glassmorphism"), feedback visuel immédiat (Toasts, SweetAlert2), navigation fluide.
- **Maintenabilité** : Architecture MVC stricte, code commenté, respect des normes PSR (PHP Standards Recommendations), séparation claire des responsabilités (SOC).
- **Compatibilité** : Support des navigateurs modernes (Chrome, Firefox, Safari, Edge) et affichage adaptatif sur tous les terminaux.

---

### Cas d’utilisation (Use Case)

Le diagramme de cas d'utilisation identifie deux acteurs principaux :

1.  **Utilisateur (Participant)** :

    - S'inscrire / Se connecter.
    - Rechercher des événements.
    - S'inscrire à un événement.
    - Gérer son profil et ses favoris.
    - Télécharger ses billets.

2.  **Administrateur** :
    - _Hérite de tous les droits de l'Utilisateur._
    - Gérer les événements (CRUD).
    - Gérer les catégories.
    - Superviser les inscriptions.
    - Accéder aux statistiques globales.

## 2.2. Analyse par fonctionnalité

Le tableau ci-dessous décompose l'application en modules fonctionnels majeurs, détaillant les sous-fonctionnalités implémentées pour chaque section.

| Section                | Sous-fonctionnalités principales                                                                                                                                                                                                                    |
| :--------------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Authentification**   | • Inscription utilisateurs avec validation regex.<br>• Login sécurisé avec sessions persistantes.<br>• Hachage des mots de passe (BCrypt).<br>• Réinitialisation de mot de passe (Token email).<br>• Protection Brute-force (LoginRateLimiter).     |
| **Gestion des Events** | • CRUD complet (Créer, Lire, Mettre à jour, Supprimer).<br>• Moteur de recherche (AJAX) et filtres avancés.<br>• Gestion des favoris (AJAX).<br>• Vue Calendrier interactive.<br>• Gestion des médias (Upload images).                              |
| **Administration**     | • Dashboard analytique (Graphiques Chart.js).<br>• Gestion dynamique des catégories.<br>• Outils d'export (PDF listes participants).<br>• Modération des contenus et utilisateurs.<br>• Supervision des KPIs (Total inscrits, Taux de remplissage). |
| **Utilisateur**        | • Gestion des inscriptions (Rejoindre/Quitter).<br>• Espace "Mes Événements" (À venir / Passés).<br>• Génération de Billets électroniques (QR Code).<br>• Interface de profil personnalisable (Avatar).                                             |
| **Notifications**      | • Alertes visuelles temps réel (Header).<br>• Notifications email transactionnelles.<br>• Centre de notifications (Admin & User).<br>• Feedback utilisateur (Succès/Erreur via Toasts).                                                             |
| **Profils & Comptes**  | • Édition des informations personnelles.<br>• Changement sécurisé de mot de passe.<br>• Historique des activités (Logs).<br>• Gestion de l'avatar (Upload/Défaut).                                                                                  |
| **Transversales**      | • UI Design Premium (Glassmorphism, Animations).<br>• Sécurité Backend (Middleware Auth).<br>• Architecture MVC modulaire.<br>• Optimisation des requêtes SQL (Jointures).                                                                          |

## 2.3. Conception Technique

Cette section présente l'architecture technique mise en œuvre pour répondre aux besoins analysés.

### Métriques du Projet

L'application repose sur une structure robuste et modulaire :

- **Contrôleurs : 9** (`AuthController`, `EventController`, `InscriptionController`, `DashboardController`, `ProfileController`, `NotificationController`, `FavoriteController`, `CategoryController`, `ForgotPasswordController`).
- **Modèles (Tables DB) : 8** (`User`, `Evenement`, `Inscription`, `Categorie`, `Notification`, `Favorite`, `LoginRateLimiter`, `PasswordReset`).
- **Routes : 40+** (Gérées via un routeur central `index.php` avec dispatching dynamique).

### Architecture Logicielle (MVC)

Le projet suit le pattern de conception **Modèle-Vue-Contrôleur (MVC)** pour assurer une séparation claire des préoccupations :

- **Modèle (M)** : Gère la logique métier et les interactions avec la base de données (DAO sur `PDO`). Les modèles encapsulent les règles de validation et de traitement des données.
- **Vue (V)** : Responsable de l'affichage des données et de l'interface utilisateur. Utilise HTML5, CSS3, et Bootstrap, sans logique métier complexe.
- **Contrôleur (C)** : Orchestre les interactions. Il reçoit les requêtes de l'utilisateur, interroge le Modèle, et renvoie la Vue appropriée.

```mermaid
graph TD
    User((Utilisateur)) -->|Requête HTTP| Router[Routeur (index.php)]
    Router -->|Dispatch| Controller[Contrôleur]
    Controller -->|Interroge| Model[Modèle]
    Model -->|Données SQL| DB[(Base de Données)]
    DB -->|Résultats| Model
    Model -->|Objets/Arrays| Controller
    Controller -->|Données| View[Vue]
    View -->|HTML Rendu| User
```

### Modélisation des Données (Base de Données)

Le schéma de la base de données relationnelle a été conçu pour garantir l'intégrité des données et optimiser les performances.

**Entités Principales (Tables) :**

1.  **users** : Stocke les comptes (id, nom, prenom, email, password, role, avatar).
2.  **categories** : Catégorisation des événements (id, nom).
3.  **events** : Informations événements (id, titre, description, date, heure, lieu, capacite, image, category_id, created_by).
4.  **inscriptions** : Table de liaison User-Event (id, user_id, event_id, date_inscription).
5.  **favorites** : Table de liaison pour les favoris (id, user_id, event_id).
6.  **notifications** : Système d'alertes (id, user_id, type, message, is_read, created_at).

**Relations Clés :**

- `events` appartient à une `category` (1,1).
- `users` peuvent avoir plusieurs `inscriptions` (0,n).
- `events` peuvent avoir plusieurs `inscriptions` (0,n).
- `favorites` lie `users` et `events` (n,n).

```mermaid
erDiagram
    USERS ||--o{ INSCRIPTIONS : "makes"
    USERS ||--o{ FAVORITES : "likes"
    USERS ||--o{ NOTIFICATIONS : "receives"
    EVENTS ||--o{ INSCRIPTIONS : "has"
    EVENTS ||--o{ FAVORITES : "is_liked"
    CATEGORIES ||--|{ EVENTS : "classifies"

    USERS {
        int id PK
        string email
        string password
        string role
    }

    EVENTS {
        int id PK
        string titre
        text description
        datetime date_event
        int category_id FK
    }

    INSCRIPTIONS {
        int id PK
        int user_id FK
        int event_id FK
        datetime created_at
    }
```

### Diagrammes de Séquence

**Processus d'Authentification (Login)**

Ce diagramme illustre le flux sécurisé de connexion d'un utilisateur.

```mermaid
sequenceDiagram
    actor U as Utilisateur
    participant V as Vue Login
    participant C as AuthController
    participant M as User Model
    participant DB as Base de Données

    U->>V: Saisit Email/Password
    V->>C: POST /login
    C->>M: findByEmail(email)
    M->>DB: SELECT * FROM users WHERE email = ?
    DB-->>M: User Data
    M-->>C: User Object
    C->>C: password_verify(hash)
    alt Identifiants valides
        C->>C: Création Session
        C-->>V: Redirection Dashboard
    else Identifiants invalides
        C-->>V: Erreur "Login Incorrect"
    end
```

**Processus d'Inscription à un Événement**

Ce diagramme détaille les vérifications effectuées lors d'une inscription.

```mermaid
sequenceDiagram
    actor U as Utilisateur
    participant V as Vue Événement
    participant C as InscriptionController
    participant E as Event Model
    participant I as Inscription Model
    participant N as Notification Service

    U->>V: Clique "S'inscrire"
    V->>C: POST /inscrire (event_id)
    C->>E: checkCapacity(event_id)
    E-->>C: Places disponibles OK
    C->>I: isAlreadyRegistered(user, event)
    I-->>C: False
    C->>I: create(user, event)
    I-->>C: Success
    C->>N: sendNotification("Inscription confirmée")
    C-->>V: Succès + Mise à jour UI
```
