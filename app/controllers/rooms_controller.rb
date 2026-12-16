class RoomsController < ApplicationController
  def index
    @rooms = Room.order(:number)
  end
end
