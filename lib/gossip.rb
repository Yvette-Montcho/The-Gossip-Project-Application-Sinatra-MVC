# lib/gossip.rb — Modèle Gossip (couche M du MVC)
# Ce fichier contient toute la logique métier liée aux potins :
# création, lecture, recherche et mise à jour dans la base de données CSV

# Charge la bibliothèque Ruby standard pour lire/écrire des fichiers CSV
require 'csv'

# Définit la classe Gossip qui représente un potin dans l'application
class Gossip

  # Déclare les accesseurs pour @author et @content
  # attr_accessor crée automatiquement les méthodes getter (.author, .content)
  # et setter (.author=, .content=) pour ces deux attributs d'instance
  attr_accessor :author, :content

  # Chemin relatif vers le fichier CSV servant de base de données
  # Cette constante centralise le chemin pour éviter de le dupliquer partout
  DB_PATH = './db/gossip.csv'

  # ─────────────────────────────────────────────
  # MÉTHODE initialize — Constructeur de la classe
  # Appelée automatiquement lors d'un Gossip.new(author, content)
  # ─────────────────────────────────────────────
  def initialize(author, content)
    # Stocke l'auteur du potin dans une variable d'instance
    @author = author

    # Stocke le contenu du potin dans une variable d'instance
    @content = content
  end

  # ─────────────────────────────────────────────
  # MÉTHODE #save — Enregistre le gossip dans le CSV
  # Appelée sur une instance : Gossip.new("Alice", "Bob est sympa").save
  # ─────────────────────────────────────────────
  def save
    # Ouvre le CSV en mode "ajout binaire" (ab = append binary)
    # "ab" garantit qu'on ajoute une ligne sans effacer les données existantes
    CSV.open(DB_PATH, 'ab') do |csv|
      # Insère une nouvelle ligne avec deux colonnes : auteur et contenu
      csv << [@author, @content]
    end
  end

  # ─────────────────────────────────────────────
  # MÉTHODE DE CLASSE .all — Retourne tous les gossips
  # Méthode de classe (self.) → appelée sur la classe, pas sur une instance
  # Exemple : Gossip.all  →  [<Gossip>, <Gossip>, ...]
  # ─────────────────────────────────────────────
  def self.all
    # Initialise un tableau vide qui va accumuler les objets Gossip
    all_gossips = []

    # Vérifie que le fichier CSV existe avant de le lire
    # Evite une erreur si la BDD est vide ou inexistante au premier lancement
    return all_gossips unless File.exist?(DB_PATH)

    # Lit chaque ligne du CSV et la transforme en objet Gossip
    CSV.read(DB_PATH).each do |csv_line|
      # csv_line[0] = première colonne (auteur), csv_line[1] = seconde (contenu)
      all_gossips << Gossip.new(csv_line[0], csv_line[1])
    end

    # Retourne le tableau rempli d'objets Gossip
    return all_gossips
  end

  # ─────────────────────────────────────────────
  # MÉTHODE DE CLASSE .find — Cherche un gossip par son numéro
  # L'id commence à 1 (pas 0) pour correspondre à l'URL /gossips/1
  # Exemple : Gossip.find(2)  →  le 2ème potin enregistré
  # ─────────────────────────────────────────────
  def self.find(id)
    # Récupère tous les gossips sous forme d'array
    gossips = self.all

    # Retourne le gossip à la position id-1 (l'id 1 correspond à l'index 0)
    # Retourne nil si l'id est hors des limites du tableau
    gossips[id - 1]
  end

  # ─────────────────────────────────────────────
  # MÉTHODE DE CLASSE .update — Modifie un gossip existant
  # Réécrit entièrement le CSV avec les données mises à jour
  # Exemple : Gossip.update(2, "Alice", "Nouveau contenu")
  # ─────────────────────────────────────────────
  def self.update(id, new_author, new_content)
    # Charge tous les gossips existants dans un tableau
    gossips = self.all

    # Accède au gossip à modifier (id 1 → index 0) et met à jour ses attributs
    gossips[id - 1].author  = new_author
    gossips[id - 1].content = new_content

    # Réécrit le CSV en mode "écriture" (wb = write binary), ce qui efface l'ancien contenu
    # puis ré-enregistre tous les gossips avec les modifications
    CSV.open(DB_PATH, 'wb') do |csv|
      # Parcourt tous les gossips et écrit chaque ligne mise à jour
      gossips.each do |gossip|
        csv << [gossip.author, gossip.content]
      end
    end
  end

end
