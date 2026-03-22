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

class Property < ApplicationRecord
  belongs_to :agent

  PROPERTY_TYPES = %w[house apartment townhouse].freeze
  STATUSES       = %w[active sold off_market].freeze

  validates :title,         presence: true
  validates :price,         presence: true, numericality: { greater_than: 0 }
  validates :location,        presence: true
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
