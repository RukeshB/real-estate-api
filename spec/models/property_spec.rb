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

require 'rails_helper'

RSpec.describe Property, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
