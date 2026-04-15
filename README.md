# 🗞️ The Gossip Project — Application Sinatra MVC

> Projet réalisé dans le cadre de la formation **ETP4A** (Week 5, Jour 1)  
> Cours : **Initiation à Rails — Franck Sinatra**

---

## 📖 Description

**The Gossip Project** est une application web dynamique développée avec le framework Ruby **Sinatra**.  
Elle permet à une communauté de partager et consulter des potins anonymes (ou non).

C'est une application **bas-niveau**, construite à la main, qui met en pratique les fondamentaux du développement web :

- Lancement d'un **serveur local** avec Rack/Puma
- Architecture **MVC** (Model-View-Controller)
- Définition de **routes HTTP** (GET et POST)
- Rendu dynamique de pages HTML avec des **vues ERB**
- **Base de données CSV** gérée manuellement
- Gestion de **formulaires HTML** et du hash `params`

---

## ✨ Fonctionnalités

| Fonctionnalité | Route | Méthode HTTP |
|---|---|---|
| Lister tous les potins | `/` | GET |
| Formulaire de création | `/gossips/new` | GET |
| Créer un potin | `/gossips/new` | POST |
| Voir un potin en détail | `/gossips/:id` | GET |
| Formulaire d'édition | `/gossips/:id/edit` | GET |
| Modifier un potin | `/gossips/:id/edit` | POST |

---

## 🗂️ Architecture du projet

```
the_big_project_sinatra/
├── config.ru          ← Point d'entrée Rack : lance le serveur
├── Gemfile            ← Dépendances Ruby (gems)
├── .gitignore         ← Fichiers exclus de Git
├── db/
│   └── gossip.csv     ← Base de données (un potin par ligne)
└── lib/
    ├── controller.rb  ← Contrôleur : routes et logique HTTP
    ├── gossip.rb      ← Modèle : classe Gossip + accès BDD
    └── views/
        ├── layout.erb      ← Template partagé (nav + styles CSS)
        ├── index.erb       ← Liste de tous les potins
        ├── new_gossip.erb  ← Formulaire de création
        ├── show.erb        ← Détail d'un potin
        └── edit.erb        ← Formulaire de modification
```

L'architecture suit le pattern **MVC** :
- **Model** → `lib/gossip.rb` — logique métier et accès à la BDD
- **View** → `lib/views/*.erb` — affichage HTML
- **Controller** → `lib/controller.rb` — routes et orchestration

---

## 🚀 Exécution avec VS Code

### Extensions VS Code à installer

Avant de commencer, installe ces extensions dans VS Code :

| Extension | Identifiant | Rôle |
|---|---|---|
| **Ruby LSP** | `Shopify.ruby-lsp` | Autocomplétion, erreurs Ruby en temps réel |
| **ERB Formatter/Beautify** | `aliariff.vscode-erb-beautify` | Formatage des fichiers `.erb` |
| **VSCode Ruby** | `wingrunr21.vscode-ruby` | Coloration syntaxique Ruby |
| **Git Lens** | `eamodio.gitlens` | Navigation avancée dans l'historique Git |
| **indent-rainbow** | `oderwat.indent-rainbow` | Visualisation des niveaux d'indentation |

Pour installer une extension : `Ctrl+Shift+X` → rechercher l'identifiant → cliquer sur **Install**.

---

### Prérequis

- [Ruby](https://www.ruby-lang.org/) ≥ 3.0 installé (`ruby --version` pour vérifier)
- [Bundler](https://bundler.io/) installé (`gem install bundler`)

---

### Étapes d'installation et de lancement

**1. Cloner le dépôt**

```bash
git clone https://github.com/TON_USERNAME/gossip-sinatra-app.git
cd gossip-sinatra-app
```

**2. Ouvrir dans VS Code**

```bash
code .
```

**3. Installer les dépendances**

Ouvre le terminal intégré VS Code (`Ctrl+ù` ou `Ctrl+` `` ` ``) et lance :

```bash
bundle install
```

**4. Lancer le serveur**

```bash
# Option A — Lancement simple (redémarrage manuel nécessaire après modification)
bundle exec rackup -p 4567

# Option B — Rechargement automatique (recommandé en développement)
bundle exec rerun -- rackup -p 4567
```

**5. Ouvrir l'application**

Ouvre ton navigateur et va sur : **http://localhost:4567**

---

### Arrêter le serveur

Dans le terminal VS Code : `Ctrl+C`

---

## 🔧 Commandes utiles

```bash
# Installer les gems du Gemfile
bundle install

# Lancer le serveur sur le port 4567
rackup -p 4567

# Lancer le serveur avec rechargement automatique
bundle exec rerun -- rackup -p 4567

# Lancer la console Ruby interactive pour tester la classe Gossip
irb -r ./lib/gossip.rb
```

---

## 📊 Base de données

Les potins sont stockés dans `db/gossip.csv`.  
Chaque ligne représente un potin avec deux colonnes : `auteur,contenu`.

Exemple de contenu du fichier :
```
Alice,Bob arrive toujours en retard le lundi matin !
Anonyme,Quelqu'un a mangé le gâteau de l'anniversaire de Carla...
```

---

## 📚 Technologies utilisées

| Technologie | Version | Rôle |
|---|---|---|
| [Ruby](https://www.ruby-lang.org/) | 4.0.1 | Langage de programmation |
| [Sinatra](http://sinatrarb.com/) | ~> 3.x | Framework web |
| [Puma](https://puma.io/) | ~> 6.x | Serveur web |
| [Rack](https://rack.github.io/) | ~> 3.x | Interface serveur |
| [Rerun](https://github.com/alexch/rerun) | ~> 0.14 | Rechargement auto en dev |
| CSV (stdlib Ruby) | — | Base de données fichier |
| ERB (stdlib Ruby) | — | Templating HTML |

---

## 🛤️ Progression dans le projet

- [x] Architecture MVC avec Sinatra
- [x] Page index : liste tous les gossips
- [x] Formulaire de création d'un gossip
- [x] Enregistrement en base CSV
- [x] Page show : détail d'un gossip
- [x] Routes dynamiques (`/gossips/:id`)
- [x] Édition d'un gossip existant
- [ ] Commentaires sur les potins *(bonus non implémenté)*

---

## 🎓 Contexte pédagogique

Ce projet a été réalisé dans le cadre de la formation **ETP4A** (Entrepreneurs et Technopreneurs pour l'Afrique), semaine 5.  
Il constitue une introduction pratique aux concepts de développement web avant d'aborder **Ruby on Rails**.

---

*The Gossip Project — Parce que les potins méritent une vraie BDD* 😄
