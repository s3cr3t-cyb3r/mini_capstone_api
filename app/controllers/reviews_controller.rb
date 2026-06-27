class ReviewsController < ApplicationController
    def index
        reviews = Review.all

        render json: reviews
    end

    def show
        review = Review.find_by(id: params[:id])

        render json: review
    end

    def create
        review = Review.create(
            product_name: params[:product_name],
            rating: params[:rating],
            description: params[:description]
        )

        render json: review
    end

    def update
        review = Review.find_by(id: params[:id])

        review.update(
            product_name: params[:product_name],
            rating: params[:rating],
            description: params[:description]
        )

        render json: review
    end

    def delete
        review = Review.find_by(id: params[:id])

        review.destroy

        render json: { message: "Review Deleted" }
    end
end