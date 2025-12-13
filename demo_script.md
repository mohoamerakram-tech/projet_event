# Guide de Démonstration Visuelle (Sans Voix)

Ce guide est conçu pour une vidéo sans commentaires audio. Tout doit passer par vos mouvements de souris et les réactions de l'interface.

## 💡 Conseils pour une Démo "Silencieuse"

- **Curseur :** Bougez la souris _lentement_ et de manière fluide. Évitez les mouvements brusques.
- **Focus :** Laissez la souris posée 2 secondes sur les éléments importants (boutons, titres) avant de cliquer (effet "Hover").
- **Zoom :** Si nécessaire, zoomez légèrement dans le navigateur (110%) pour que le texte soit bien lisible.
- **Pauses :** Attendez toujours que les animations ou les messages de confirmation (pop-ups) soient bien visibles avant de changer de page.

---

## ⏱️ Structure & Actions Visuelles

### 1. Introduction & Design (0:00 - 1:00)

- **Vue :** Page d'accueil (`home.php`) déconnecté.
- **Action :** Scrollez doucement de haut en bas pour montrer l'ensemble de la page.
- **Action :** Passez la souris sur les cartes d'événements pour déclencher les effets de survol (transparence/glassmorphism).
- **Action :** Montrez le bouton "Login" en haut à droite en le survolant insistance.

### 2. Parcours Membre (1:00 - 3:00)

- **Vue :** Formulaire de connexion/inscription.
- **Action :** Cliquez sur "Register". Remplissez le formulaire à une vitesse normale (pas trop vite).
- **Action :** Une fois connecté, sur le **Dashboard User** :
  - Utilisez la **Barre de Recherche** : Tapez un mot clé (ex: "Concert") et _attendez_ que les résultats s'affichent sans rechargement de page (AJAX).
  - Supprimez le texte pour réafficher tous les événements.
  - **Inscription :** Cliquez sur "Register" sur un événement.
  - **Focus Visuel 👁️ :** Laissez le curseur sur le message de succès vert qui apparaît.
  - Allez dans l'onglet **"My Events"** et montrez que l'événement est bien listé.

### 3. Parcours Administrateur (3:00 - 6:00)

- **Action :** Déconnexion puis Connexion avec le compte **Admin**.
- **Vue :** Dashboard Admin.
- **Action :**
  - Passez la souris sur les cartes de **Statistiques** en haut (Total Events, Users, etc.).
  - **Création :** Cliquez sur "Add Event".
  - **Upload :** Lors de la sélection de l'image, montrez bien la fenêtre de sélection de fichier.
  - **Catégories :** Sélectionnez une catégorie (montrez le changement visuel).
  - Validez le formulaire.
  - **Focus Visuel 👁️ :** Montrez le nouvel événement dans la liste (il devrait être en premier ou dernier).
- **Gestion des Inscrits :**
  - Cliquez sur l'icône "Liste des participants" d'un événement.
  - **Export :** Cliquez sur le bouton "Export CSV".
  - **Preuve :** Ouvrez le fichier Excel/CSV téléchargé et montrez-le à l'écran pendant 3-4 secondes.

### 4. Conclusion Technique & Responsive (6:00 - 7:00)

- **Vue :** Page d'accueil ou Dashboard.
- **Action (Responsive) :** Redimensionnez la fenêtre de votre navigateur pour la rendre étroite (taille mobile).
  - Montrez que le menu devient un "Burger Menu" ou que les cartes s'empilent proprement.
  - Remettez la fenêtre en plein écran.
- **Fin :** Retournez sur la page d'accueil, faites un dernier scroll lent vers le footer et arrêtez la vidéo.
