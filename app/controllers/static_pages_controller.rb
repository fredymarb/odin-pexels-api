class StaticPagesController < ApplicationController
  def index
    if params[:collection_id].present?
      service = PexelsService.new(params[:collection_id])
      response = service.get_collection_photos(params[:collection_id])

      @collection_photos = response["media"] || []
    else
      @collection_photos = []
    end
  end
end
