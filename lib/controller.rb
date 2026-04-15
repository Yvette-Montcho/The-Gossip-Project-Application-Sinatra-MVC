# lib/controller.rb — Contrôleur principal de l'application (couche C du MVC)
# Ce fichier définit toutes les routes HTTP et orchestre les échanges
# entre les modèles (données) et les vues (HTML affiché à l'utilisateur)

# Charge la bibliothèque Sinatra en mode classe (plus propre que le mode script)
require 'sinatra/base'

# Charge le modèle Gossip (couche M du MVC) pour pouvoir l'utiliser dans les routes
require 'gossip'

# Définit la classe ApplicationController qui hérite de Sinatra::Base
# L'héritage donne accès à toutes les fonctionnalités de Sinatra (routes, views, etc.)
class ApplicationController < Sinatra::Base

  # Indique à Sinatra où se trouvent les fichiers de vues (.erb)
  # __FILE__ représente le chemin du fichier actuel (controller.rb)
  set :views, File.expand_path('../views', __FILE__)

  # ─────────────────────────────────────────────
  # ROUTE GET '/' — Page d'accueil / Index
  # Répond aux requêtes GET sur l'URL racine du site
  # ─────────────────────────────────────────────
  get '/' do
    # Récupère tous les gossips depuis la base de données CSV via Gossip.all
    # Passe l'array de gossips à la vue index.erb via la variable locale :gossips
    erb :index, locals: { gossips: Gossip.all }
  end

  # ─────────────────────────────────────────────
  # ROUTE GET '/gossips/new' — Formulaire de création
  # Affiche le formulaire HTML pour créer un nouveau gossip
  # ─────────────────────────────────────────────
  get '/gossips/new' do
    # Affiche la vue new_gossip.erb (formulaire vide)
    erb :new_gossip
  end

  # ─────────────────────────────────────────────
  # ROUTE POST '/gossips/new' — Traitement du formulaire
  # Reçoit les données soumises par le formulaire et crée le gossip en base
  # ─────────────────────────────────────────────
  post '/gossips/new' do
    # Récupère l'auteur saisi dans le champ 'gossip_author' du formulaire
    author = params['gossip_author']

    # Récupère le contenu saisi dans le champ 'gossip_content' du formulaire
    content = params['gossip_content']

    # Crée une nouvelle instance Gossip avec les données du formulaire,
    # puis appelle .save pour l'enregistrer dans le CSV
    Gossip.new(author, content).save

    # Redirige l'utilisateur vers la page d'accueil après la création
    redirect '/'
  end

  # ─────────────────────────────────────────────
  # ROUTE GET '/gossips/:id' — Page de détail (Show)
  # :id est une variable d'URL dynamique (ex: /gossips/3 → id = "3")
  # ─────────────────────────────────────────────
  get '/gossips/:id' do
    # Convertit l'id de String en Integer (les paramètres d'URL sont toujours des strings)
    id = params['id'].to_i

    # Cherche le gossip correspondant à cet id dans la base de données
    gossip = Gossip.find(id)

    # Si le gossip n'existe pas, renvoie une erreur 404 avec un message explicite
    halt 404, '<h1>Gossip introuvable</h1>' if gossip.nil?

    # Affiche la vue show.erb en lui passant le gossip trouvé et son id
    erb :show, locals: { gossip: gossip, id: id }
  end

  # ─────────────────────────────────────────────
  # ROUTE GET '/gossips/:id/edit' — Formulaire d'édition
  # Affiche un formulaire pré-rempli avec les données du gossip à modifier
  # ─────────────────────────────────────────────
  get '/gossips/:id/edit' do
    # Convertit l'id en entier
    id = params['id'].to_i

    # Récupère le gossip à éditer
    gossip = Gossip.find(id)

    # Si introuvable, arrête le traitement et renvoie une erreur 404
    halt 404, '<h1>Gossip introuvable</h1>' if gossip.nil?

    # Affiche la vue edit.erb avec le gossip pré-rempli
    erb :edit, locals: { gossip: gossip, id: id }
  end

  # ─────────────────────────────────────────────
  # ROUTE POST '/gossips/:id/edit' — Traitement de la modification
  # Reçoit les nouvelles données et met à jour le gossip en base
  # ─────────────────────────────────────────────
  post '/gossips/:id/edit' do
    # Récupère l'id du gossip à modifier
    id = params['id'].to_i

    # Récupère les nouvelles valeurs envoyées par le formulaire d'édition
    new_author  = params['gossip_author']
    new_content = params['gossip_content']

    # Met à jour le gossip en base de données via la méthode de classe Gossip.update
    Gossip.update(id, new_author, new_content)

    # Redirige vers la page de détail du gossip modifié
    redirect "/gossips/#{id}"
  end

end
