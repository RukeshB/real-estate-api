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

require 'rails_helper'

RSpec.describe Property, type: :model do
  it "is invalid without a title" do
    property = build(:property, title: nil)
    expect(property).not_to be_valid
  end

  it "is invalid without a price" do
    property = build(:property, price: nil)
    expect(property).not_to be_valid
  end

  it "is invalid with a negative price" do
    property = build(:property, price: -100)
    expect(property).not_to be_valid
  end

  it "is invalid without a location" do
    property = build(:property, location: nil)
    expect(property).not_to be_valid
  end

  it "is invalid with an invalid property_type" do
    property = build(:property, property_type: "castle")
    expect(property).not_to be_valid
  end
end
