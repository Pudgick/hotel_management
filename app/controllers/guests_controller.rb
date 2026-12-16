class GuestsController < ApplicationController
  def index
    @guests = Guest.order(:name)
  end
end
