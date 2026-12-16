require "test_helper"
require "zip"

class ExportsTest < ActionDispatch::IntegrationTest
  def extract(file)
    assert_response :success
    assert_match(/attachment/, response.headers["Content-Disposition"])
    xml = nil
    Zip::File.open_buffer(StringIO.new(response.body.b)) { |zip| xml = zip.read(file) }
    xml.force_encoding("UTF-8")
  end

  test "excel reports include full stay and empty rooms" do
    login
    get report_bookings_path(format: :xlsx), params: { start_date: "2027-01-11", end_date: "2027-01-11" }
    xml = extract("xl/worksheets/sheet1.xml")
    assert_includes xml, "Анна"
    assert_includes xml, "9600"
    get occupancy_bookings_path(format: :xlsx)
    xml = extract("xl/worksheets/sheet1.xml")
    assert_includes xml, "102"
    assert_includes xml, "<v>0</v>"
  end

  test "word documents are scoped to the guest" do
    user = login("guest")
    get rooms_path
    b = bookings(:first)
    get invoice_booking_path(b, format: :docx)
    assert_response :not_found
    guests(:anna).update!(user: user)
    get confirmation_booking_path(b, format: :docx)
    xml = extract("word/document.xml")
    assert_includes xml, "Анна"
    assert_includes xml, "10.01.2027"
    get invoice_booking_path(b, format: :docx)
    xml = extract("word/document.xml")
    assert_includes xml, "9 600,00"
    assert_includes xml, "<w:tbl>"
    get occupancy_bookings_path(format: :xlsx)
    assert_response :forbidden
  end
end
