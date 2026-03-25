# app/controllers/api/v1/listings_controller.rb
class Api::V1::ListingsController < ApplicationController
  # GET /api/v1/listings
  #
  # Returns a paginated list of properties with optional filters.
  #
  # @param location [String] Filter by location (optional).
  # @param price_min [Decimal] Filter by minimum price (optional).
  # @param price_max [Decimal] Filter by maximum price (optional).
  # @param beds [Integer] Filter by number of beds (optional).
  # @param baths [Integer] Filter by number of baths (optional).
  # @param property_type [String] Filter by type - house/apartment/townhouse (optional).
  # @param keyword [String] Search in title and description (optional).
  # @param page [Integer] Page number (optional, default: 1).
  # @param per_page [Integer] Results per page (optional, default: 10).
  # @example Request
  #   GET /api/v1/listings?location=Thamel&beds=3&price_min=5000000
  # @example Success Response
  #   HTTP 200 OK
  #   {
  #     "data": [...],
  #     "pagination": {
  #       "current_page": 1,
  #       "total_pages": 5,
  #       "total_count": 50,
  #       "per_page": 10
  #     }
  #   }
  def index
    listings = ListingSearchService.new(params, admin_request?).call

    render json: {
      data: ActiveModelSerializers::SerializableResource.new(
        listings,
        each_serializer: PropertySerializer
      ),
      pagination: pagination_meta(listings)
    }, status: :ok
  end

  private

  def pagination_meta(listings)
    {
      current_page: listings.current_page,
      total_pages:  listings.total_pages,
      total_count:  listings.total_count,
      per_page:     listings.limit_value
    }
  end
end
