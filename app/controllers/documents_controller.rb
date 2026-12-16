class DocumentsController < ApplicationController
  skip_before_action :authenticate_user!, only: :photo

  def show
    file = visible_bookings.find(params[:id]).document
    return head :not_found unless file.attached?
    response.headers["Cache-Control"] = "private, no-store"
    send_data file.download, filename: file.filename.to_s, disposition: "attachment"
  end

  def photo
    photo = ActiveStorage::Attachment.find_by!(id: params[:id], record_type: "Room", name: "photos")
    return head :unsupported_media_type unless %w[image/jpeg image/png image/webp].include?(photo.content_type)
    image = if params[:size] == "thumb"
      photo.variant(resize_to_limit: [300, 300]).processed
    else
      photo
    end
    send_data image.download, type: image.content_type, disposition: "inline"
  end
end
