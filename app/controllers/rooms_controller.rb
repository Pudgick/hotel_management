class RoomsController < ApplicationController
  before_action :admin_only, except: %i[index show]
  before_action :set_room, only: %i[show edit update destroy]

  def index
    load_rooms
    respond_to do |format|
      format.html { render partial: "results" if turbo_frame_request? }
      format.turbo_stream do
        render turbo_stream: turbo_stream.replace("rooms", partial: "rooms/results")
      end
    end
  end

  def load_rooms
    @rooms = Room.order(:number)
    @rooms = @rooms.with_attached_photos
    @rooms = @rooms.where(price_per_night: params[:min_price].to_d..) if params[:min_price].present?
    @rooms = @rooms.where(price_per_night: ..params[:max_price].to_d) if params[:max_price].present?
    @rooms = @rooms.where(room_type: params[:room_type]) if params[:room_type].present?
    @rooms = @rooms.where(capacity: params[:capacity].to_i..) if params[:capacity].present?
    if params[:check_in].present? || params[:check_out].present?
      arrival = Date.iso8601(params[:check_in].to_s)
      departure = Date.iso8601(params[:check_out].to_s)
      raise Date::Error unless arrival < departure
      @rooms = @rooms.where.not(id: Booking.overlapping(arrival, departure).select(:room_id))
    end
  rescue Date::Error
    @rooms = Room.none
    @error = "Укажите обе даты. Выезд должен быть позже заезда."
  end

  private :load_rooms

  def show; end
  def edit; end

  def new
    @room = Room.new
  end

  def create
    @room = Room.new(room_params)
    if @room.save
      redirect_to @room, notice: "Сохранено"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @room.update(room_params)
      redirect_to @room, notice: "Обновлено", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @room.destroy
      redirect_to rooms_path, notice: "Удалено", status: :see_other
    else
      redirect_to @room, alert: "Сначала удалите связанные бронирования"
    end
  end

  private

  def set_room
    @room = Room.find(params[:id])
  end

  def room_params
    params.require(:room).permit(:number, :room_type, :capacity, :price_per_night, photos: [])
  end
end
