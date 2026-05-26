class Garment < ApplicationRecord
  belongs_to :user

  validates :clothing_type, presence: true, inclusion: { in: %w[shirt pants jacket dress skirt shorts shoes], message: "%{value} is not a valid clothing type" }
  validates :size, inclusion: { in: %w[XS S M L XL XXL], message: "%{value} is not a valid size" }
  validates :color, presence: true, inclusion: { in: %w[red blue green black white grey yellow orange purple pink], message: "%{value} is not a valid color" }
  validates :name, presence: true, length: { minimum: 3, maximum: 100 }
end
