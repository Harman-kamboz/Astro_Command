module Astrology
  class DailyHoroscopeService
    Result = Struct.new(:data)

    def self.daily_horoscope(sign)
      response = Astrology::ApiClient.new.daily_horoscope(sign, Time.zone.now.in_time_zone("Asia/Kolkata").iso8601)
      debugger
      daily = response.parsed_response.dig("data", "daily_predictions", 0)
      predictions = map_predictions(daily["predictions"])
      ai_response = Astrology::Ai::GroqClient.chat(predictions)
      content = ai_response.dig("choices", 0, "message", "content")
      ai_data = JSON.parse(content, symbolize_names: true)

      success(
        sign_name: daily.dig("sign", "name"),
        symbol:    daily.dig("sign_info", "unicode_symbol"),
        aspect:    daily["aspects"]&.first,
        transits:  daily["transits"],
        **ai_data
      )
    end

    def self.map_predictions(predictions)
      predictions.index_by { |p| p["type"].downcase }
    end

    def self.success(data)
      Result.new(data)
    end
  end
end
