class User < ApplicationRecord
  has_many :garments, dependent: :destroy

  validates :username, presence: true, length: { minimum: 3 }, uniqueness: true
end
