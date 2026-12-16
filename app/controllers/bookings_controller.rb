class BookingsController < ApplicationController
  before_action :admin_only, except: %i[index show]
  before_action :set_booking, only: %i[show edit update destroy]

  def index
    @bookings = visible_bookings.includes(:guest, :room).order(:id)
  end

  def show; end
  def edit; end

  def new
    @booking = Booking.new
  end

  def create
    @booking = Booking.new(booking_params)
    if @booking.save
      redirect_to @booking, notice: "Сохранено"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @booking.update(booking_params)
      redirect_to @booking, notice: "Обновлено", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @booking.destroy
      redirect_to bookings_path, notice: "Удалено", status: :see_other
    else
      redirect_to @booking, alert: "Сначала удалите связанные бронирования"
    end
  end

  private

  def set_booking
    @booking = visible_bookings.find(params[:id])
  end

  def booking_params
    params.require(:booking).permit(:room_id, :guest_id, :check_in, :check_out, :status, :document, guest_attributes: %i[name email phone])
  end
end
