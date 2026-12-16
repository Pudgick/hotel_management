class Room < ApplicationRecord
  has_many_attached :photos
  has_many :bookings, dependent: :restrict_with_error
  validates :number, presence: true, uniqueness: true
  validates :room_type, presence: true
  validates :capacity, numericality: { only_integer: true, greater_than: 0 }
  validates :price_per_night, numericality: { greater_than: 0 }
end
