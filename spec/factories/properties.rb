# == Schema Information
#
# Table name: properties
#
#  id             :bigint           not null, primary key
#  baths          :integer          default(0), not null
#  beds           :integer          default(0), not null
#  description    :text
#  internal_notes :text
#  location       :string           not null
#  price          :decimal(12, 2)   not null
#  property_type  :string           not null
#  status         :string           default("active"), not null
#  title          :string           not null
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#  agent_id       :bigint           not null
#
# Indexes
#
#  index_properties_on_agent_id       (agent_id)
#  index_properties_on_baths          (baths)
#  index_properties_on_beds           (beds)
#  index_properties_on_location       (location)
#  index_properties_on_price          (price)
#  index_properties_on_property_type  (property_type)
#  index_properties_on_status         (status)
#
# Foreign Keys
#
#  fk_rails_...  (agent_id => agents.id)
#

FactoryBot.define do
  factory :property do
    title { Faker::Address.community }
    description { Faker::Lorem.paragraph }
    price { Faker::Number.decimal(l_digits: 7, r_digits: 2) }
    beds { rand(1..5) }
    baths { rand(1..4) }
    location { Faker::Address.city }
    property_type { %w[house apartment townhouse].sample }
    status { %w[active sold off_market].sample }
    internal_notes { Faker::Lorem.sentence }
    association :agent
  end
end
