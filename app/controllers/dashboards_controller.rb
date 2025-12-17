class DashboardsController < ApplicationController
  before_action :authenticate_user!

  def show
    # In a real app, we'd link User to Customer.
    # For this build, we'll try to find a Customer with the same email, 
    # or just show a placeholder if none exists yet.
    @customer = Customer.find_by(email: current_user.email)
    
    if @customer
      @subscription = @customer.subscriptions.last
      @service_logs = @customer.service_logs.order(service_date: :desc).limit(5)
    end
    
    # Simulated Weather Data (Real app would use OpenWeather Service)
    @forecast = {
      temp: -14,
      condition: "Snow",
      snow_accumulation: 5.2,
      alert: "Heavy Snow Warning"
    }
  end
end
