require "test_helper"

class HotelTest < ActionDispatch::IntegrationTest
  test "public pages and admin screens" do
    %w[/ /about /contact /users/sign_in /users/sign_up].each do |url|
      get url
      assert_response :success
    end
    get rooms_path
    assert_redirected_to new_user_session_path
    login
    [rooms(:standard), guests(:anna), bookings(:first)].each do |record|
      [polymorphic_path(record.class), polymorphic_path(record), new_polymorphic_path(record.class), edit_polymorphic_path(record)].each do |url|
        get url
        assert_response :success
      end
    end
  end

  test "guest can access only own files and reservations" do
    user = login("guest")
    get rooms_path
    assert_response :success
    b = bookings(:first)
    b.document.attach(io: StringIO.new("example"), filename: "demo.txt")
    get document_path(b)
    assert_response :not_found
    get booking_path(b)
    assert_response :not_found
    get new_booking_path
    assert_response :forbidden
    get guests_path
    assert_response :forbidden
    guests(:anna).update!(user: user)
    get document_path(b)
    assert_response :success
    assert_equal "example", response.body
  end

  test "both nested forms persist data" do
    login
    stay = { room_id: rooms(:suite).id, check_in: "2027-01-14", check_out: "2027-01-15" }
    assert_difference "Booking.count", 3 do
      post bookings_path, params: { booking: stay.merge(guest_attributes: { name: "Света", email: "s@example.com" }) }
      assert_response :redirect
      post guests_path, params: { guest: { name: "Александр", email: "a@example.com", bookings_attributes: [stay.merge(room_id: rooms(:standard).id), stay.merge(check_in: "2027-01-15", check_out: "2027-01-17")] } }
      assert_response :redirect
    end
  end
end
