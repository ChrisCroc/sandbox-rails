class OutfitGarment < ApplicationRecord
  belongs_to :outfit
  # belongs_to :outfit crée une association entre le modèle OutfitGarment et le modèle Outfit, indiquant que chaque enregistrement dans la table outfit_garments est lié à un outfit spécifique. Cela permet d'accéder facilement à l'outfit associé à un garment dans une tenue.
  belongs_to :garment
  # belongs_to :garment crée une association entre le modèle OutfitGarment et le modèle Garment, indiquant que chaque enregistrement dans la table outfit_garments est lié à un garment spécifique. Cela permet d'accéder facilement au garment associé à une tenue.
  # L'association belongs_to est utilisée pour établir une relation de type "appartenance" entre les modèles, ce qui facilite la gestion des données et les requêtes associées.
  # En utilisant belongs_to, Rails s'attend à ce que les tables correspondantes aient des clés étrangères (outfit_id et garment_id) pour maintenir l'intégrité référentielle entre les modèles.

  validates :garment_id, uniqueness: { scope: :outfit_id }
  # validates :garment_id, uniqueness: { scope: :outfit_id } vérifie que chaque garment_id est unique pour un outfit_id donné dans la table outfit_garments. Cela signifie qu'un même garment ne peut pas être associé à un même outfit plus d'une fois, ce qui garantit l'intégrité des données et évite les doublons dans les associations entre outfits et garments.end
end
