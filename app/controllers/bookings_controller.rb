class BookingsController < ApplicationController
  before_action :admin_only, except: %i[index show invoice confirmation]
  before_action :set_booking, only: %i[show edit update destroy invoice confirmation]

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

  def report
    start_date = Date.iso8601(params[:start_date].to_s)
    end_date = Date.iso8601(params[:end_date].to_s)
    raise Date::Error if end_date < start_date
    @bookings = Booking.includes(:room, :guest).overlapping(start_date, end_date + 1).order(:check_in)
    response.headers["Content-Disposition"] = 'attachment; filename="bookings.xlsx"'
  rescue Date::Error
    redirect_to bookings_path, alert: "Проверьте даты отчёта"
  end

  def occupancy
    @counts = Room.left_joins(:bookings).group(:number).order(:number).count("bookings.id")
    response.headers["Content-Disposition"] = 'attachment; filename="occupancy.xlsx"'
  end

  def confirmation
    response.headers["Content-Disposition"] = "attachment; filename=confirmation-#{@booking.id}.docx"
  end

  def invoice
    response.headers["Content-Disposition"] = "attachment; filename=invoice-#{@booking.id}.docx"
  end

  private

  def set_booking
    @booking = visible_bookings.find(params[:id])
  end

  def booking_params
    params.require(:booking).permit(:room_id, :guest_id, :check_in, :check_out, :status, :document, guest_attributes: %i[name email phone])
  end
end
