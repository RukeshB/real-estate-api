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

FactoryBot.define do
  factory :agent do
    name { "MyString" }
    email { "MyString" }
    phone { "MyString" }
  end
end
