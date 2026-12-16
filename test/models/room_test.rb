require "test_helper"

class RoomTest < ActiveSupport::TestCase
  test "number is required and unique" do
    room = rooms(:standard).dup
    assert_not room.save
    assert room.errors.of_kind?(:number, :taken)
    room.number = ""
    assert_not room.save
    assert room.errors.of_kind?(:number, :blank)
  end

  test "positive price and capacity" do
    room = rooms(:standard)
    [0, -1].each do |n|
      assert_not room.update(price_per_night: n)
      assert_not room.reload.update(capacity: n)
    end
  end
end
