require "net/http"
require "json"
module Astrology
  module Ai
    class GroqClient
      GROQ_URL = Rails.application.credentials.dig(:groq, :url)
      GROQ_API_KEY = Rails.application.credentials.dig(:groq, :api_key)

      def self.chat(predictions)
        prompt = build_prompt(predictions)
        uri = URI(GROQ_URL)

        http = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl = true

        request = Net::HTTP::Post.new(uri)
        request["Authorization"] = "Bearer #{GROQ_API_KEY}"
        request["Content-Type"] = "application/json"

        request.body = {
          model: "llama-3.3-70b-versatile",
          messages: [
            { role: "user", content: prompt }
          ]
        }.to_json
        response = http.request(request)
        JSON.parse(response.body)
      end

      def self.build_prompt(predictions)
        <<~TEXT
          You are a professional astrologer.

          Rewrite the horoscope below in a natural, friendly tone.
          Return ONLY valid JSON in this exact structure:

          {
            "general": "...",
            "love": "...",
            "career": "...",
            "health": "..."
          }

          Horoscope data:
          General: #{predictions["general"]}
          Love: #{predictions["love"]}
          Career: #{predictions["career"]}
          Health: #{predictions["health"]}
        TEXT
      end
    end
  end
end
