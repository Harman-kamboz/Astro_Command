class GenerateAiHoroscopeJob < ApplicationJob
  queue_as :default

  def perform(horoscope_id)
    horoscope = Horoscope.find(horoscope_id)

    horoscope.update!(
      ai_summary: Ai::HoroscopeExplainer.generate(horoscope.raw_data, language: "English"),
      ai_summary_hi: Ai::HoroscopeExplainer.generate(horoscope.raw_data, language: "Hindi"),
      ai_summary_es: Ai::HoroscopeExplainer.generate(horoscope.raw_data, language: "Spanish")
    )
  end
end
