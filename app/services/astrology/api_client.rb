module Astrology
  class ApiClient
    include HTTParty
    base_uri 'https://api.prokerala.com'

    def initialize
      @client_id = "f05d0153-4295-44a4-99c9-ce50c191986a"
      @client_secret = "O3NwJ6Dsm8zozjw1LUwT3rlq9VGJrr1hAZjaB2hH"
      @token = fetch_token
    end

    # Get access token
    def fetch_token
      resp = self.class.post(
        "/token",
        body: {
          grant_type: 'client_credentials',
          client_id: @client_id,
          client_secret: @client_secret
        }
      )
      resp.parsed_response['access_token']
    end

    def headers
      {
        "Authorization" => "Bearer #{@token}",
        "Content-Type" => "application/json"
      }
    end

    def daily_horoscope(sign, datetime)
      self.class.get(
        "/v2/horoscope/daily/advanced",
        headers: headers,
        query: {
          sign: sign,
          datetime: datetime,
          type: "all"
        }
      )
    end
  end
end
