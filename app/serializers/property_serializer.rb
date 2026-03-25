class PropertySerializer < ActiveModel::Serializer
  attributes :id,
             :title,
             :description,
             :price,
             :beds,
             :baths,
             :location,
             :property_type,
             :created_at,
             :updated_at

  belongs_to :agent

  # admin only fields
  attribute :status,         if: :admin?
  attribute :internal_notes, if: :admin?

  def admin?
    Current.user&.is_admin == true
  end
end
