class Outfit < ApplicationRecord
  belongs_to :user
  has_many :outfit_garments, dependent: :destroy
  # has_many :outfit_garments, dependent: :destroy permet de s'assurer que lorsque un outfit est supprimé, tous les enregistrements associés dans la table outfit_garments sont également supprimés. Cela maintient l'intégrité des données en évitant les références orphelines à des garments qui ne sont plus associés à un outfit.
  has_many :garments, through: :outfit_garments
  # has_many :garments, through: :outfit_garments permet de créer une association indirecte entre Outfit et Garment à travers le modèle OutfitGarment. Cela signifie qu'un outfit peut avoir plusieurs garments associés à travers les enregistrements dans la table outfit_garments.
  # En utilisant has_many :garments, through: :outfit_garments, on peut facilement accéder aux garments associés à un outfit sans avoir à interroger directement la table outfit_garments, ce qui simplifie les requêtes et améliore la lisibilité du code.
  # Cette association facilite également la gestion des données en permettant de créer, mettre à jour ou supprimer des associations entre outfits et garments de manière plus intuitive à travers les méthodes fournies par ActiveRecord.
  # En résumé, has_many :garments, through: :outfit_garments établit une relation de plusieurs à plusieurs entre Outfit et Garment, en utilisant le modèle intermédiaire OutfitGarment pour gérer les associations entre les deux modèles.

  validates :name, presence: true, uniqueness: { scope: :user_id }
  # Vérifie que le nom de l'outfit est présent et unique pour chaque utilisateur
  # scope: :user_id permet de s'assurer que deux utilisateurs différents peuvent avoir des outfits avec le même nom, mais un même utilisateur ne peut pas avoir deux outfits avec le même nom.
end
