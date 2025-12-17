class DailyOperationsJob < ApplicationJob
  queue_as :default

  def perform
    weather = WeatherService.new.forecast
    
    # Log Weather
    WeatherLog.create!(
      log_date: Date.today,
      snow_cm: weather[:snow_cm],
      temp_c: weather[:temp],
      forecast: weather[:condition]
    )

    # Logic: If Snow > 5cm OR (Summer and Sunny)
    is_snow_event = weather[:snow_cm] > 5.0
    is_lawn_day = Date.today.month.between?(5, 9) && weather[:temp] > 15
    
    if is_snow_event || is_lawn_day
      route = RouteOptimizerService.new.generate_route
      
      path_data = JSON.parse(route.optimized_path)
      message = if is_snow_event
        "Alert: #{path_data.size} Driveways, #{weather[:snow_cm]}cm Snow. Route Generated."
      else
        "Mow Day: Perfect conditions. Route Generated."
      end
      
      AlertService.new.notify_admin(message)
    end
  end
end
