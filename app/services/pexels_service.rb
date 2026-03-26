class PexelsService
  include HTTParty
  base_uri "https://api.pexels.com/v1"

  def get_collection_photos(collection_id)
    self.class.get(
      "/collections/#{collection_id}",
      headers: {
        "Authorization" => pexels_api_key
      }
    )
  end

  private

  def pexels_api_key
    Rails.application.credentials.pexels[:api_key]
  end
end
