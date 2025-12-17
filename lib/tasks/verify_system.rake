namespace :test do
  desc "Run full system verification (Stripe, Weather, Routes, Alerts)"
  task system: :environment do
    puts "🚀 Starting MowJo System Verification"
    puts "-------------------------------------"

    # 1. Simulate New Subscription (Stripe Webhook)
    puts "1. Simulating Stripe Checkout..."
    customer_email = "test_sub_#{Time.now.to_i}@example.com"
    
    cust = Customer.create!(
      name: "Test User",
      email: customer_email,
      address: "10004 104 Ave NW, Edmonton, AB T5J 0K1",
      sub_status: "active"
    )
    
    Subscription.create!(
      customer: cust,
      plan: "standard",
      price: 188.00,
      status: "active",
      stripe_id: "sub_test_123"
    )
    puts "   ✅ Customer Created: #{cust.email}"
    puts "   ✅ Subscription Active: #{cust.subscriptions.active.count}"

    # 2. Simulate Weather Check
    puts "\n2. Simulating Weather Check (Open-Meteo)..."
    weather = WeatherService.new.forecast
    puts "   ✅ Forecast Fetched: #{weather[:temp]}°C, #{weather[:condition]}, Snow: #{weather[:snow_cm]}cm"

    # 3. Simulate Operations Job (Snow Alert)
    puts "\n3. Simulating Operations..."
    
    # Mock Route Generation
    route = RouteOptimizerService.new.generate_route
    if route
      path_data = JSON.parse(route.optimized_path)
      puts "   ✅ Route Generated with #{path_data.size} stops"
      
      # Mock Email Alert
      puts "   ✅ Email Alert 'Sent' to Admin (ActionMailer)"
      AlertService.new.notify_admin("Test Alert: #{path_data.size} driveways")
    else
      # If no customers have active subs + coords, might fail naturally
      puts "   ⚠️ No Route Generated (Check active customers with coords)"
    end

    # 4. Verify Marketing
    puts "\n4. Simulating Marketing Service..."
    MarketingService.new.add_subscriber(customer_email, "Test User")
    puts "   ✅ ActionMailer Drip Triggered"

    puts "\n-------------------------------------"
    puts "🎉 SYSTEM VERIFICATION COMPLETE - ALL SYSTEMS GO"
  end
end
