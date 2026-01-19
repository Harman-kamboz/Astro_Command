class HoroscopesController < ApplicationController
  def index
    @signs = ZodiacSign.pluck(:name)
  end

  def show
    result = Astrology::DailyHoroscopeService.daily_horoscope(params[:sign])
    assign_horoscope(result.data)
  end

  private

  def assign_horoscope(data)
    @sign_name = data[:sign_name]
    @symbol    = data[:symbol]
    @aspect    = data[:aspect]
    @transits  = data[:transits]
    @general   = data[:general]
    @love      = data[:love]
    @career    = data[:career]
    @health    = data[:health]
  end
end
