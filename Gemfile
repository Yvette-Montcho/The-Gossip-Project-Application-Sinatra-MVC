# Gemfile — déclare les dépendances Ruby (gems) du projet
# Bundler lit ce fichier pour installer toutes les gems nécessaires

# Source officielle pour télécharger les gems
source 'https://rubygems.org'

# Version de Ruby utilisée sur cette machine
ruby '4.0.1'

# Framework web minimaliste — le cœur de l'application (inclut Sinatra::Base)
gem 'sinatra', '~> 4.0'

# Serveur web Rack utilisé par Sinatra pour écouter les requêtes HTTP
gem 'puma'

# Commande `rackup` pour lancer le serveur (séparée de Rack depuis la v3)
gem 'rackup'

# Bibliothèque CSV : retirée des gems par défaut depuis Ruby 3.4 — doit être explicite
gem 'csv'

# Relance automatiquement le serveur quand un fichier est modifié (mode développement)
gem 'rerun'
