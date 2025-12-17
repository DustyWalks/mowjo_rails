class WeatherService
  include HTTParty
  base_uri 'https://api.open-meteo.com/v1'

  def initialize
    # Edmonton Coordinates
    @lat = 53.55
    @lng = -113.49
  end

  def forecast
    # Fetch hourly data for next 24 hours to sum snowfall
    response = self.class.get("/forecast", query: {
      latitude: @lat,
      longitude: @lng,
      hourly: 'temperature_2m,precipitation,snowfall',
      current: 'temperature_2m,precipitation',
      timezone: 'America/Edmonton'
    })

    if response.success?
      # Sum next 24h snowfall
      hourly_snow = response['hourly']['snowfall'].first(24).sum
      current_temp = response['current']['temperature_2m']
      
      {
        snow_cm: hourly_snow, # Open-Meteo returns cm for snowfall
        temp: current_temp,
        condition: parse_condition(hourly_snow, current_temp)
      }
    else
      Rails.logger.error "Open-Meteo Error: #{response.code}"
      { snow_cm: 0, temp: -10, condition: "Unknown" }
    end
  rescue => e
    Rails.logger.error "WeatherService Error: #{e.message}"
    { snow_cm: 0, temp: -10, condition: "Error" } 
  end

  private

  def parse_condition(snow, temp)
    if snow > 0
      "Snowing (#{snow}cm)"
    elsif temp < -20
      "Deep Freeze"
    else
      "Clear"
    end
  end
end
