class ZodiacSign < ApplicationRecord
  has_many :horoscopes, dependent: :destroy
end
