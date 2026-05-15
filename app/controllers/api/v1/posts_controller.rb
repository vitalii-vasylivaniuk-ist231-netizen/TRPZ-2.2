module Api
  module V1
    class PostsController < ApplicationController
      before_action :set_post, only: [:show, :update, :destroy]

      def index
        # Перевіряємо, чи запит іде через юзера (/api/v1/users/1/posts) чи просто (/api/v1/posts)
        if params[:user_id]
          posts = User.find(params[:user_id]).posts
        else
          posts = Post.all
        end
        render json: posts
      end

      def show
        render json: @post
      end

      def create
        post = Post.new(post_params)
        
        # Якщо пост створюється через маршрут юзера, автоматично підставляємо його ID
        post.user_id = params[:user_id] if params[:user_id].present?

        if post.save
          render json: post, status: :created
        else
          render json: { errors: post.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        if @post.update(post_params)
          render json: @post
        else
          render json: { errors: @post.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        @post.destroy
        head :no_content
      end

      private

      def set_post
        @post = Post.find(params[:id])
      end

      def post_params
        params.require(:post).permit(:title, :description, :user_id)
      end
    end
  end
end