class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :rememberable, :validatable
  has_one :guest, dependent: :nullify
  validates :role, inclusion: { in: %w[guest admin] }

  def admin?
    role == "admin"
  end
end
