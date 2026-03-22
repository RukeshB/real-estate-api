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
class Property < ApplicationRecord
  belongs_to :agent

  PROPERTY_TYPES = %w[house apartment townhouse].freeze
  STATUSES       = %w[active sold off_market].freeze

  validates :title,         presence: true
  validates :price,         presence: true, numericality: { greater_than: 0 }
  validates :location,      presence: true
  validates :property_type, presence: true, inclusion: { in: PROPERTY_TYPES }
  validates :status,        presence: true, inclusion: { in: STATUSES }
  validates :beds,          numericality: { greater_than_or_equal_to: 0 }
  validates :baths,         numericality: { greater_than_or_equal_to: 0 }

  # Scopes for filtering
  scope :by_location,       ->(location) { where(location: location) }
  scope :by_type,         ->(type)   { where(property_type: type) }
  scope :by_status,       ->(status) { where(status: status) }
  scope :by_beds,         ->(beds)   { where(beds: beds) }
  scope :by_baths,        ->(baths)  { where(baths: baths) }
  scope :by_price_min,    ->(min)    { where("price >= ?", min) }
  scope :by_price_max,    ->(max)    { where("price <= ?", max) }
  scope :by_keyword,      ->(keyword){ where("title ILIKE ? OR description ILIKE ?", "%#{keyword}%", "%#{keyword}%") }
end
