require "test_helper"

class RoomsControllerTest < ActionDispatch::IntegrationTest
  test "index and turbo search" do
    login("guest")
    get rooms_path
    assert_response :success
    assert_select "article", 2
    get rooms_path, params: { check_in: "2027-01-11", check_out: "2027-01-14", min_price: 1000 }, headers: { "Turbo-Frame" => "rooms" }
    assert_response :success
    assert_select "turbo-frame#rooms article", 1
    assert_includes response.body, "Люкс"
    assert_not_includes response.body, "<html"
  end
end
