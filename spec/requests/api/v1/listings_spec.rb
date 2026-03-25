require 'rails_helper'

describe 'Listings API', type: :request do
  let!(:agent) { create(:agent) }
  let!(:properties) { create_list(:property, 5, agent: agent) }
  let(:user) { create(:user) }
  let(:headers) do
    token = JsonWebToken.encode(user_id: user.id)
    { 'Authorization' => "Bearer #{token}" }
  end

  describe 'GET /api/v1/listings' do
    it 'returns a list of properties' do
      get '/api/v1/listings', headers: headers
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)['data'].length).to eq(5)
    end
  end

  describe 'GET /api/v1/listings/:id' do
    it 'returns a property' do
      property = properties.first
      get "/api/v1/listings/#{property.id}", headers: headers
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)['id']).to eq(property.id)
    end

    it 'returns 404 if property not found' do
      get "/api/v1/listings/999999", headers: headers
      expect(response).to have_http_status(:not_found)
    end
  end
end
