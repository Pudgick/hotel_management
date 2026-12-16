class GuestsController < ApplicationController
  before_action :admin_only
  before_action :set_guest, only: %i[show edit update destroy]

  def index
    @guests = Guest.order(:id)
  end

  def show; end
  def edit; end

  def new
    @guest = Guest.new
  end

  def create
    @guest = Guest.new(guest_params)
    if @guest.save
      redirect_to @guest, notice: "Сохранено"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @guest.update(guest_params)
      redirect_to @guest, notice: "Обновлено", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @guest.destroy
      redirect_to guests_path, notice: "Удалено", status: :see_other
    else
      redirect_to @guest, alert: "Сначала удалите связанные бронирования"
    end
  end

  private

  def set_guest
    @guest = Guest.find(params[:id])
  end

  def guest_params
    params.require(:guest).permit(:name, :phone, :email, bookings_attributes: %i[id room_id check_in check_out])
  end
end
