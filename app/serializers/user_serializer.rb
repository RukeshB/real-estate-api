class UserSerializer < ActiveModel::Serializer
  attributes :id, :name, :email, :is_admin, :token

  def token
    JsonWebToken.encode(user_id: object.id)
  end
end
