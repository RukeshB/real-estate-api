# == Schema Information
#
# Table name: properties
#
#  id             :integer          not null, primary key
#  title          :string
#  description    :text
#  price          :decimal(, )
#  beds           :integer
#  baths          :integer
#  suburb         :string
#  property_type  :string
#  status         :string
#  internal_notes :text
#  agent_id       :integer          not null
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#
# Indexes
#
#  index_properties_on_agent_id  (agent_id)
#

FactoryBot.define do
  factory :property do
    title { "MyString" }
    description { "MyText" }
    price { "9.99" }
    beds { 1 }
    baths { 1 }
    suburb { "MyString" }
    property_type { "MyString" }
    status { "MyString" }
    internal_notes { "MyText" }
    agent { nil }
  end
end
