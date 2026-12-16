module ApplicationHelper
  def money(value)
    number_to_currency(value, unit: "₽", format: "%n %u", delimiter: " ", separator: ",")
  end

  def room_price(room)
    money(room.price_per_night)
  end
end
