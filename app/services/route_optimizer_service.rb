class RouteOptimizerService
  def generate_route
    # Fetch active customers with coordinates
    customers = Customer.active.where.not(latitude: nil)
    return unless customers.any?

    # Simple Optimization: Sort North to South (Latitude Descending)
    # This is a robust heuristic for West Edmonton (Grid Layout)
    optimized_order = customers.order(latitude: :desc)
    
    path_data = optimized_order.map do |c| 
      { 
        id: c.id, 
        lat: c.latitude, 
        lng: c.longitude, 
        address: c.address 
      } 
    end

    Route.create!(
      route_date: Date.today,
      optimized_path: path_data.to_json,
      status: "pending"
    )
  end
end
