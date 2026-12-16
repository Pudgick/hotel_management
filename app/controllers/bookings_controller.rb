class BookingsController < ApplicationController
  def index
    @bookings = Booking.includes(:room, :guest).order(:check_in)
  end
end
