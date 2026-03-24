puts "Seeding agents..."

agents = 5.times.map do
  { name: Faker::Name.name }
end

seeded_agents = agents.map do |agent_data|
  email = "#{agent_data[:name].downcase.gsub(' ', '.')}@gmail.com"

  Agent.find_or_create_by!(email: email) do |agent|
    agent.name  = agent_data[:name]
    agent.phone = Faker::PhoneNumber.phone_number
  end
end

puts "Seeding properties..."

properties = [
  {
    title:          "Spacious House in Thamel",
    description:    "A beautiful spacious house located in the heart of Thamel, close to restaurants, shops and tourist areas. Features traditional Newari architecture with modern amenities.",
    price:          15_000_000,
    beds:           4,
    baths:          3,
    location:       "Thamel",
    property_type:  "house",
    status:         "active",
    internal_notes: "Owner willing to negotiate. Property has been on market for 2 months."
  },
  {
    title:          "Modern Apartment in Baneshwor",
    description:    "Brand new apartment in Baneshwor with stunning city views. Walking distance to banks, hospitals and government offices.",
    price:          8_500_000,
    beds:           2,
    baths:          2,
    location:       "Baneshwor",
    property_type:  "apartment",
    status:         "active",
    internal_notes: "New construction. Builder offering 2 year warranty."
  },
  {
    title:          "Traditional House in Bhaktapur",
    description:    "Charming traditional Newari house in the heritage city of Bhaktapur. Close to Bhaktapur Durbar Square and cultural attractions.",
    price:          12_000_000,
    beds:           3,
    baths:          2,
    location:       "Bhaktapur",
    property_type:  "house",
    status:         "active",
    internal_notes: "Heritage property. Requires renovation approval from municipality."
  },
  {
    title:          "Luxury Apartment in Lazimpat",
    description:    "High-end apartment in the prestigious Lazimpat area, close to embassies and five-star hotels. 24/7 security and parking included.",
    price:          22_000_000,
    beds:           3,
    baths:          3,
    location:       "Lazimpat",
    property_type:  "apartment",
    status:         "active",
    internal_notes: "Expat-friendly building. Many embassy staff residents."
  },
  {
    title:          "Family House in Maharajgunj",
    description:    "Well maintained family home in the quiet residential area of Maharajgunj. Large garden and garage. Close to international schools.",
    price:          18_000_000,
    beds:           5,
    baths:          3,
    location:       "Maharajgunj",
    property_type:  "house",
    status:         "active",
    internal_notes: "Owner relocating abroad. Quick sale preferred."
  },
  {
    title:          "Cozy Apartment in Boudha",
    description:    "Peaceful apartment near the famous Boudhanath Stupa. Great for meditation and spiritual living. Mountain views from rooftop.",
    price:          6_500_000,
    beds:           2,
    baths:          1,
    location:       "Boudha",
    property_type:  "apartment",
    status:         "active",
    internal_notes: "Popular with foreign Buddhist community."
  },
  {
    title:          "Newly Built Townhouse in Koteshwor",
    description:    "Brand new townhouse in the growing Koteshwor area. Easy access to Ring Road and Bhaktapur highway. Modern kitchen and solar water heater.",
    price:          9_000_000,
    beds:           3,
    baths:          2,
    location:       "Koteshwor",
    property_type:  "townhouse",
    status:         "active",
    internal_notes: "Builder accepting installment payment."
  },
  {
    title:          "Spacious House in Budhanilkantha",
    description:    "Large house in the peaceful hill area of Budhanilkantha with panoramic Himalayan views. Clean air and quiet neighborhood perfect for families.",
    price:          25_000_000,
    beds:           5,
    baths:          4,
    location:       "Budhanilkantha",
    property_type:  "house",
    status:         "active",
    internal_notes: "Rare property with Himalayan view. High demand area."
  },
  {
    title:          "Well Maintained Apartment in Patan",
    description:    "Comfortable apartment in the cultural city of Patan, close to Patan Durbar Square and Mangalbazar. Good rental income potential.",
    price:          7_500_000,
    beds:           2,
    baths:          2,
    location:       "Patan",
    property_type:  "apartment",
    status:         "sold",
    internal_notes: "Already sold. Kept for records."
  },
  {
    title:          "Modern House in Kirtipur",
    description:    "Affordable modern house on the outskirts of Kathmandu in Kirtipur. Close to Tribhuvan University. Good for faculty and students.",
    price:          11_000_000,
    beds:           3,
    baths:          2,
    location:       "Kirtipur",
    property_type:  "house",
    status:         "off_market",
    internal_notes: "Owner temporarily off market. May relist in 3 months."
  }
]

properties.each do |property_data|
  Property.find_or_create_by!(title: property_data[:title]) do |property|
    property.description    = property_data[:description]
    property.price          = property_data[:price]
    property.beds           = property_data[:beds]
    property.baths          = property_data[:baths]
    property.location       = property_data[:location]
    property.property_type  = property_data[:property_type]
    property.status         = property_data[:status]
    property.internal_notes = property_data[:internal_notes]
    property.agent          = seeded_agents.sample
  end
end

puts "Seeding users..."

users = [
  { name: "Admin User",           is_admin: true  },
  { name: Faker::Name.name,  is_admin: false },
  { name: Faker::Name.name,  is_admin: false },
  { name: Faker::Name.name,  is_admin: false },
  { name: Faker::Name.name,  is_admin: false },
]

users.each do |user_data|
  email = "#{user_data[:name].downcase.gsub(' ', '.')}@gmail.com"

  User.find_or_create_by!(email: email) do |user|
    user.name     = user_data[:name]
    user.password = "password"
    user.is_admin = user_data[:is_admin]
  end
end


puts "✅ Done!"
puts "   Agents:     #{Agent.count}"
puts "   Properties: #{Property.count}"
puts "   Users: #{User.count}"
