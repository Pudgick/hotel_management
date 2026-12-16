require "test_helper"

class BookingTest < ActiveSupport::TestCase
  test "overlap rejected, adjacent dates permitted" do
    first = bookings(:first)
    other = first.dup
    assert_not other.save
    assert_includes other.errors[:base], "Номер занят на выбранные даты"
    assert other.update(check_in: first.check_out, check_out: first.check_out + 2, status: nil)
    assert_equal "pending", other.status
    assert_equal 6400, other.total
    assert other.update(status: "confirmed")
    assert_not other.update(check_out: other.check_in)
  end

  test "conflicting nested bookings roll back together" do
    attrs = bookings(:first).attributes.slice("check_in", "check_out").merge(room_id: rooms(:suite).id)
    assert_no_difference ["Guest.count", "Booking.count"] do
      assert_not Guest.new(name: "Test", email: "sample@example.com", bookings_attributes: [attrs, attrs]).save
    end
  end
end
