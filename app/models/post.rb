class Post < ApplicationRecord
  belongs_to :creator, class_name: 'User'

  # the M:M logic
  has_many :post_editors
  has_many :editors, through: :post_editors
end
