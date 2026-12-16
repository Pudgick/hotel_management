class Booking < ApplicationRecord
  belongs_to :room
  belongs_to :guest
  validates :check_in, :check_out, presence: true
  validates :check_out, comparison: { greater_than: :check_in, message: "должен быть позже заезда" }, if: -> { check_in && check_out }
end
