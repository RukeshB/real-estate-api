# == Schema Information
#
# Table name: agents
#
#  id         :bigint           not null, primary key
#  email      :string           not null
#  name       :string           not null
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
