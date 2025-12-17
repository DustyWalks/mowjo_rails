# Admin
User.create!(email: 'admin@mowjo.com', password: 'password123', password_confirmation: 'password123', role: 'admin')

# Client
client_user = User.create!(email: 'client@mowjo.com', password: 'password123', password_confirmation: 'password123', role: 'client')

# Real Edmonton Addresses
addresses = [
  "10004 104 Ave NW, Edmonton, AB T5J 0K1",
  "10235 124 St, Edmonton, AB T5N 1P9",
  "11205 107 Ave NW, Edmonton, AB T5H 0Y2",
  "12304 107 Ave NW, Edmonton, AB T5M 1Z1",
  "14925 111 Ave NW, Edmonton, AB T5M 2P5",
  "8702 Meadowlark Rd NW, Edmonton, AB T5R 5W5",
  "9908 109 St NW, Edmonton, AB T5K 1H5",
  "10909 88 Ave NW, Edmonton, AB T6G 0Z3",
  "11400 71 Ave NW, Edmonton, AB T6G 0A5",
  "9828 104 Ave NW, Edmonton, AB T5J 0J6"
]

50.times do |i|
  cust = Customer.create!(
    name: "Customer #{i + 1}",
    address: addresses.sample,
    email: "customer#{i + 1}@example.com",
    phone: "587-555-01#{i.to_s.rjust(2, '0')}",
    sub_status: ['active', 'active', 'active', 'paused'].sample,
    last_service: Date.today - rand(1..14).days,
    next_due: Date.today + rand(1..7).days,
    notes: "Please close the gate.",
    referral_code: "REF#{i + 9000}"
  )
  
  Subscription.create!(
    customer: cust,
    plan: 'standard',
    price: 188.00,
    status: cust.sub_status,
    stripe_id: "sub_mock_#{i}",
    referral_credits: 0
  )
end

puts "Seeded 50 customers and 2 users."
