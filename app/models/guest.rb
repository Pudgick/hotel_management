class Guest < ApplicationRecord
  belongs_to :user, optional: true
  has_many :bookings, dependent: :restrict_with_error
  accepts_nested_attributes_for :bookings, reject_if: :all_blank
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
