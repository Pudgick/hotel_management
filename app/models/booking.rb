class Booking < ApplicationRecord
  has_one_attached :document
  belongs_to :room
  belongs_to :guest
  accepts_nested_attributes_for :guest, reject_if: :all_blank
  validates :check_in, :check_out, presence: true
  validates :check_out, comparison: { greater_than: :check_in, message: "должен быть позже заезда" }, if: -> { check_in && check_out }

  before_validation :default_status, on: :create
  before_save :check_availability
  scope :overlapping, ->(arrival, departure) {
    where("check_in < ? AND check_out > ?", departure, arrival)
  }

  def nights
    (check_out - check_in).to_i
  end

  def total
    room.price_per_night * nights
  end

  private

  def default_status
    self.status = "pending" if status.blank?
  end

  def check_availability
    Room.lock.find(room_id)
    if room.bookings.where.not(id: id).overlapping(check_in, check_out).exists?
      errors.add(:base, "Номер занят на выбранные даты")
      throw :abort
    end
  end
end
