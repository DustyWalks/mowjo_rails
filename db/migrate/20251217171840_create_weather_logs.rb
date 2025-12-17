class CreateWeatherLogs < ActiveRecord::Migration[7.2]
  def change
    create_table :weather_logs do |t|
      t.date :log_date
      t.decimal :snow_cm
      t.decimal :temp_c
      t.decimal :precip
      t.text :forecast

      t.timestamps
    end
  end
end
