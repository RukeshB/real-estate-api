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

require 'rails_helper'

RSpec.describe Agent, type: :model do
  it "is invalid without a name" do
    agent = build(:agent, name: nil)
    expect(agent).not_to be_valid
  end

  it "is invalid without an email" do
    agent = build(:agent, email: nil)
    expect(agent).not_to be_valid
  end

  it "is invalid with a duplicate email" do
    create(:agent, email: "agent@example.com")
    agent = build(:agent, email: "agent@example.com")
    expect(agent).not_to be_valid
  end
end
