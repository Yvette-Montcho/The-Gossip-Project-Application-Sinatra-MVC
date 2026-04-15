# config.ru — fichier de démarrage Rack (Rack Up)
# Ce fichier est lu par la commande `rackup` pour lancer le serveur web
# Son rôle est unique : démarrer l'application, rien de plus

# Charge le gestionnaire de gems Bundler
require 'bundler'

# Charge automatiquement toutes les gems déclarées dans le Gemfile
Bundler.require

# Ajoute le dossier lib/ au chemin de chargement Ruby ($LOAD_PATH)
# Ainsi Ruby peut trouver les fichiers du projet sans chemin absolu
$:.unshift File.expand_path('./../lib', __FILE__)

# Charge le fichier lib/controller.rb qui définit ApplicationController
require 'controller'

# Lance l'application Sinatra — ApplicationController gère toutes les requêtes HTTP
run ApplicationController
