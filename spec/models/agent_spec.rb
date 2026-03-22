# == Schema Information
#
# Table name: agents
#
#  id         :integer          not null, primary key
#  name       :string           not null
#  email      :string           not null
#  phone      :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_agents_on_email  (email) UNIQUE
#

require 'rails_helper'

RSpec.describe Agent, type: :model do
  pending "add some examples to (or delete) #{__FILE__}"
end
