# app/services/listing_search_service.rb
class ListingSearchService
  def initialize(params, is_admin = false)
    @params   = params
    @is_admin = is_admin
  end

  def call
    properties = Property.includes(:agent)
    properties = filter_by_price_min(properties)
    properties = filter_by_price_max(properties)
    properties = filter_by_beds(properties)
    properties = filter_by_baths(properties)
    properties = filter_by_location(properties)
    properties = filter_by_type(properties)
    properties = filter_by_keyword(properties)
    properties.page(@params[:page]).per(@params[:per_page])
  end

  private

  def filter_by_price_min(properties)
    return properties unless @params[:price_min].present?
    properties.by_price_min(@params[:price_min])
  end

  def filter_by_price_max(properties)
    return properties unless @params[:price_max].present?
    properties.by_price_max(@params[:price_max])
  end

  def filter_by_beds(properties)
    return properties unless @params[:beds].present?
    properties.by_beds(@params[:beds])
  end

  def filter_by_baths(properties)
    return properties unless @params[:baths].present?
    properties.by_baths(@params[:baths])
  end

  def filter_by_location(properties)
    return properties unless @params[:location].present?
    properties.by_location(@params[:location])
  end

  def filter_by_type(properties)
    return properties unless @params[:property_type].present?
    properties.by_type(@params[:property_type])
  end

  def filter_by_keyword(properties)
    return properties unless @params[:keyword].present?
    properties.by_keyword(@params[:keyword])
  end
end
