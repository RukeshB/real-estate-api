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

class Agent < ApplicationRecord
  has_many :properties, dependent: :destroy

  validates :name,  presence: true
  validates :email, presence: true, uniqueness: true
end
