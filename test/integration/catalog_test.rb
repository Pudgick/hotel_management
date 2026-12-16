require "test_helper"

class CatalogTest < ActionDispatch::IntegrationTest
  test "the search form replaces the rooms frame through Turbo Stream" do
    login("guest")
    get rooms_path
    assert_select 'form[data-turbo-frame="rooms"][data-turbo-stream="true"]'
    get rooms_path, params: { capacity: 3, max_price: 9000 },
      headers: { "Accept" => "text/vnd.turbo-stream.html", "Turbo-Frame" => "rooms" }
    assert_response :success
    assert_equal "text/vnd.turbo-stream.html", response.media_type
    assert_select 'turbo-stream[action="replace"][target="rooms"] template turbo-frame#rooms article', 1
    assert_includes response.body, "Люкс"
    assert_not_includes response.body, "Стандарт"
  end

  test "public thumbnail preserves proportions and original file" do
    room = rooms(:standard)
    path = Rails.root.join("test/fixtures/room_photo.png")
    File.open(path) { |file| room.photos.attach(io: file, filename: "room.png", content_type: "image/png") }
    photo = room.photos.first
    get photo_path(photo, size: "thumb")
    assert_response :success
    assert_equal [300, 150], MiniMagick::Image.read(response.body).dimensions
    get photo_path(photo)
    assert_response :success
    assert_equal File.binread(path), response.body.b
  end

  test "all main navigation destinations open for administrators" do
    login
    get root_path
    [rooms_path, guests_path, bookings_path].each { |url| assert_select "nav a[href=?]", url }
    [rooms_path, guests_path, bookings_path].each do |url|
      get url
      assert_response :success
    end
  end
end
