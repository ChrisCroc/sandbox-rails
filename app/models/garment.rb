class Garment < ApplicationRecord
  belongs_to :user
  has_many :outfit_garments, dependent: :destroy
  # has_many :outfit_garments, dependent: :destroy permet de s'assurer que lorsque un garment est supprimé, tous les enregistrements associés dans la table outfit_garments sont également supprimés. Cela maintient l'intégrité des données en évitant les références orphelines à des outfits qui ne sont plus associés à un garment.
  # En utilisant dependent: :destroy, on garantit que les associations entre garments et outfits sont correctement gérées lorsque des garments sont supprimés, ce qui contribue à maintenir une base de données propre et cohérente.
  # Cette approche est particulièrement importante dans les relations de plusieurs à plusieurs, où un garment peut être associé à plusieurs outfits, et vice versa. En supprimant les enregistrements associés dans outfit_garments, on évite les problèmes de données incohérentes et les erreurs potentielles lors de l'accès aux associations entre garments et outfits.
  # En résumé, has_many :outfit_garments, dependent: :destroy est une pratique recommandée pour gérer les associations dans les relations de plusieurs à plusieurs, en assurant que les données restent cohérentes et que les références orphelines sont évitées lors de la suppression de garments.
  has_many :outfits, through: :outfit_garments
  # has_many :outfits, through: :outfit_garments permet de créer une association indirecte entre Garment et Outfit à travers le modèle OutfitGarment. Cela signifie qu'un garment peut être associé à plusieurs outfits à travers les enregistrements dans la table outfit_garments.
  # En utilisant has_many :outfits, through: :outfit_garments, on peut facilement accéder aux outfits associés à un garment sans avoir à interroger directement la table outfit_garments, ce qui simplifie les requêtes et améliore la lisibilité du code.
  # Cette association facilite également la gestion des données en permettant de créer, mettre à jour ou supprimer des associations entre garments et outfits de manière plus intuitive à travers les méthodes fournies par ActiveRecord.
  # En résumé, has_many :outfits, through: :outfit_garments établit une relation de plusieurs à plusieurs entre Garment et Outfit, en utilisant le modèle intermédiaire OutfitGarment pour gérer les associations entre les deux modèles.

  validates :clothing_type, presence: true, inclusion: { in: %w[shirt pants jacket dress skirt shorts shoes], message: "%{value} is not a valid clothing type" }
  # validates :clothing_type, presence: true, inclusion: { in: %w[shirt pants jacket dress skirt shorts shoes], message: "%{value} is not a valid clothing type" } vérifie que le type de vêtement est présent et appartient à une liste prédéfinie de types de vêtements. Si la valeur fournie n'est pas dans la liste, un message d'erreur personnalisé sera affiché indiquant que la valeur n'est pas un type de vêtement valide.
  validates :size, inclusion: { in: %w[XS S M L XL XXL], message: "%{value} is not a valid size" }
  # validates :size, inclusion: { in: %w[XS S M L XL XXL], message: "%{value} is not a valid size" } vérifie que la taille du vêtement appartient à une liste prédéfinie de tailles. Si la valeur fournie n'est pas dans la liste, un message d'erreur personnalisé sera affiché indiquant que la valeur n'est pas une taille valide.
  validates :color, presence: true, inclusion: { in: %w[red blue green black white grey yellow orange purple pink], message: "%{value} is not a valid color" }
  # validates :color, presence: true, inclusion: { in: %w[red blue green black white grey yellow orange purple pink], message: "%{value} is not a valid color" } vérifie que la couleur du vêtement est présente et appartient à une liste prédéfinie de couleurs. Si la valeur fournie n'est pas dans la liste, un message d'erreur personnalisé sera affiché indiquant que la valeur n'est pas une couleur valide.
  validates :name, presence: true, length: { minimum: 3, maximum: 100 }
end
