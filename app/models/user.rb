class User < ApplicationRecord
  has_many :garments, dependent: :destroy
  has_many :outfits, dependent: :destroy

  validates :username, presence: true, length: { minimum: 3 }, uniqueness: true
  # validates :username, presence: true, length: { minimum: 3 }, uniqueness: true vérifie que le nom d'utilisateur est présent, a une longueur minimale de 3 caractères et est unique dans la base de données. Cela garantit que chaque utilisateur a un nom d'utilisateur distinct et valide.
end
