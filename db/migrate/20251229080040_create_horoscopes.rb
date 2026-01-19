class CreateHoroscopes < ActiveRecord::Migration[8.0]
  def change
    create_table :horoscopes do |t|
      t.references :zodiac_sign, null: false, foreign_key: true
      t.date :horoscope_date
      t.string :day
      t.string :love
      t.string :general
      t.string :health
      t.string :career
      t.timestamps
    end
  end
end
