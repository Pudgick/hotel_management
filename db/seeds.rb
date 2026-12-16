rooms = [["Стандарт", 3200, 1], ["Комфорт", 4500, 2], ["Семейный", 6500, 4],
         ["Люкс", 8900, 2], ["Апартаменты", 12000, 5]].map.with_index do |(type, price, capacity), i|
  Room.find_or_create_by!(number: (101 + i).to_s) do |r|
    r.assign_attributes(room_type: type, price_per_night: price, capacity: capacity)
  end
end
guests = ["Анна Волкова", "Олег Орлов", "Ирина Белова"].map.with_index do |name, i|
  Guest.find_or_create_by!(email: "guest#{i + 1}@example.com") do |g|
    g.assign_attributes(name: name, phone: "+7000000000#{i}")
  end
end
2.times do |i|
  Booking.find_or_create_by!(room: rooms[i], guest: guests[i]) do |b|
    b.assign_attributes(check_in: Date.current + 1, check_out: Date.current + 4, status: "confirmed")
  end
end

if Rails.env.development?
  ["admin@example.com", *guests.map(&:email)].each_with_index do |email, i|
    user = User.find_or_initialize_by(email: email)
    if user.new_record?
      password = ENV.fetch("DEMO_PASSWORD") { SecureRandom.hex(9) }
      user.update!(password: password, role: i.zero? ? "admin" : "guest")
      puts "#{email} — #{password}" unless ENV["DEMO_PASSWORD"]
    end
    guests[i-1].update!(user: user) unless i.zero?
  end
end
