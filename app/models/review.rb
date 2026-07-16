class Review < ApplicationRecord
    validates :product_name, presence: true
    validates :rating, presence: true
end
