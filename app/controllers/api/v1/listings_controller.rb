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

  # GET /api/v1/listings/:id
  #
  # Returns a single property by id.
  #
  # @param id [Integer] The property id (required).
  # @return [Hash] Serialized property object if found.
  # @return [JSON] error message if not found.
  # @example Request
  #   GET /api/v1/listings/1
  # @example Success Response
  #   HTTP 200 OK
  #   {
  #     "id": 1,
  #     "title": "Spacious House in Thamel",
  #     "price": "15000000.0",
  #     "beds": 4,
  #     "baths": 3,
  #     "location": "Thamel",
  #     "property_type": "house",
  #     "agent": { ... }
  #   }
  # @example Error Response
  #   HTTP 404 Not Found
  #   {
  #     "error": "Property not found"
  #   }
  def show
    property = Property.includes(:agent).find(params[:id])

    render json: PropertySerializer.new(property).as_json, status: :ok

  rescue ActiveRecord::RecordNotFound
    render json: { error: "Property not found" }, status: :not_found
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
