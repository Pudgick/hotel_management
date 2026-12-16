class Guest < ApplicationRecord
  has_many :bookings, dependent: :restrict_with_error
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
