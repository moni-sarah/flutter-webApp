# Kamalingo Creator – Admin Panel (Flutter Web)
# Document de Spécification UI/UX (Material Design 3)
# Langue : Français
# Mascotte : Petit Ours Kamalingo 🧸

---

## 🎨 1. Identité Visuelle

### Nom de l’application
**Kamalingo Creator – Tableau d’administration**

### Mascotte
Utiliser le petit ours Kamalingo comme élément visuel secondaire :
- apparitions dans les écrans de bienvenue
- aide contextuelle
- écrans vides (“empty states”)
- bulles d’assistance

---

## 🎨 2. Style & Direction Artistique

### Palette de couleurs
| Rôle                                             | Couleur     | Code        |
| ------------------------------------------------ | ----------- | ----------- |
| **Primaire** (Boutons, accents importants)       | **#F59E0B** | Mane Middle |
| **Secondaire** (Highlights, actions secondaires) | **#FBBF24** | Main Face   |
| **Accent** (Focus, icônes)                       | **#D97706** | Mane Outer  |
| **Fond clair** (Background)                      | **#FDE68A** | Snout       |
| **Fond alternatif / Surfaces**                   | **#FCD34D** | Inner Ear   |
| **Texte foncé**                                  | **#92400E** | Details     |

### Typographie
- **Titre & UI** → *Inter Bold*
- **Texte & contenu** → *Inter Regular*
- Aligné Material 3

### Style général
- Moderne, structuré, professionnel
- Coins arrondis (radius 12–20)
- Ombres douces (Material Elevation 1–3)
- Grilles fluides
- Inspiration : **Notion + Duolingo + Material 3**

---

## 🧱 3. Composants Flutter MDC à utiliser

### AppBar (TopBar)
- Champ de recherche global
- Avatar + menu utilisateur
- Icône aide (popup mascotte)

### Navigation Rail (Sidebar)
- Dashboard
- Cours
- Leçons
- Quiz
- Bibliothèque Médias
- Administration utilisateurs
- Paramètres

Utiliser :
```dart
NavigationRail(
  labelType: NavigationRailLabelType.extended,
)
Boutons
FilledButton → actions primaires (Publier)

OutlinedButton → actions secondaires

TextButton → petites actions

Cartes
Utiliser Card( elevation: 1 ) pour :

items de cours

niveaux

catégories

médias

Tables
PaginatedDataTable pour :

liste des cours

liste des leçons

liste des quiz

liste des utilisateurs

🗂 4. Structure des Écrans (Wireframes)
4.1. Écran de connexion
Logo Kamalingo

Champ email

Champ mot de passe

Bouton “Se connecter”

Illustrations du petit ours

4.2. Dashboard (Accueil Analytics)
Nombre total de cours

Statistiques de progression

Cartes 3 colonnes

Encadré “Activité récente”

Mascotte dans les états vides

4.3. Gestion des cours (Courses List)
Table avec : Nom, Langues, Niveaux, Statut, Actions

Bouton : Créer un nouveau cours

4.4. Assistant de création de cours (Wizard)
Étapes :
Détails du cours

Niveaux (6 niveaux)

Catégories (12 catégories/niveau)

Leçons

Quiz

Médias (audio + images)

Confirmation

Publier

📝 5. Figma-Style High Fidelity (Mockups attendus)
Inclure
Couleurs réelles

Espacements MD3

Icônes Material Symbols

Composants Flutter Material 3

Mascotte Kamalingo dans :

écrans vides

astuces

bandeaux d’aide

Écrans à générer
Dashboard

Liste des cours

Éditeur de cours

Créateur de leçon

Créateur de quiz

Bibliothèque média

Modal d’upload

Import/Export JSON

Rôles & permissions

🗄 6. Base de Données (Firestore + JSON + CoreData)
Collections Firestore
bash
Copy code
admins/{id}
courses/{id}
courses/{id}/levels/{id}
courses/{id}/levels/{id}/categories/{id}
courses/{id}/levels/{id}/categories/{id}/lessons/{id}
courses/{id}/levels/{id}/categories/{id}/quizzes/{id}
Storage
bash
Copy code
/media/courses/{courseId}/images/
/media/courses/{courseId}/audio/
Export JSON exemple
json
Copy code
{
  "id": "course01",
  "title": "Débutant Lingala",
  "levels": [
    {
      "id": "L1",
      "categories": [...]
    }
  ]
}
Core Data (iOS)
Course

Level

Category

Lesson

Quiz

Media

📦 7. Workflow de création de cours
Créer cours

Ajouter niveaux

Ajouter catégories

Ajouter leçons (texte + audio + images + traductions)

Ajouter quiz

Prévisualiser

Publier

🖼 8. Médias : UI attendue
Upload Audio
Drag & drop

.mp3, .wav

Barre de progression

Analyse de durée

Upload Images
.png, .jpg, .webp

Prévisualisation

Actions
Renommer

Supprimer

Remplacer

Organiser par dossier cours/niveau

🔐 9. Rôles (Admin System)
Rôles :

Owner – accès total

Créateur – cours + leçons + quiz

Éditeur – modifications

Relecteur – validation

🗃 10. Responsive Design
Desktop : sidebar étendue

Tablet : sidebar réduite

Mobile (moins prioritaire) : mode liste