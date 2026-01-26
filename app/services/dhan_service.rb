require 'httparty'

class DhanService
  include HTTParty
  base_uri 'https://api.dhan.co'

  def initialize(broker_config)
    @broker_config = broker_config
    @headers = {
      "access-token" => @broker_config.access_token.to_s,
      "dhanClientId" => @broker_config.client_id.to_s,
      "Content-Type" => "application/json",
      "Accept" => "application/json"
    }
  end

  def refresh_session
    response = self.class.get("/v2/RenewToken", headers: @headers)

    if response.success?
      # Parse the response body
      data = response.parsed_response
      
      # Based on your input, the key is 'token'
      new_token = data["token"]

      if new_token.present?
        { success: true, access_token: new_token }
      else
        { success: false, error: "Token not found in response: #{data.inspect}" }
      end
    else
      { success: false, error: "Dhan API Error #{response.code}: #{response.message}" }
    end
  rescue StandardError => e
    { success: false, error: "Service Error: #{e.message}" }
  end
end