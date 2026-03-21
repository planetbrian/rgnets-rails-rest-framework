# post consists of a title and a body
class Post < ApplicationRecord
    validates :title, :body, presence: true
end