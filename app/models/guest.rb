class Guest < ApplicationRecord
  has_many :bookings, dependent: :restrict_with_error
end
