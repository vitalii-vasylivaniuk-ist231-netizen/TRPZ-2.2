class UserSerializer < ActiveModel::Serializer
  attributes :id, :login, :name
  
  has_many :posts
end