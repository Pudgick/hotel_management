class ApplicationController < ActionController::Base
  before_action :authenticate_user!, unless: :devise_controller?

  private

  def admin_only
    head :forbidden unless current_user.admin?
  end

  def visible_bookings
    return Booking.all if current_user.admin?
    current_user.guest&.bookings || Booking.none
  end
end
