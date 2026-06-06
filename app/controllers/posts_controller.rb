class PostsController < ApplicationController
  
  before_action :set_post , only: %i[show edit update destroy]

  # return all posts in the database
  def index
    @posts = Post.all
  end

  # return a single post with the given id
  def show
  end

  # return a createtion form for a new post
  def new 
    @post = Post.new
  end

  # create a new post with the given parameters
  def create 
    puts post_params.inspect
    @post = Post.new(post_params)
    if @post.save
      redirect_to @post , notice: "Post created successfully."
    else
      render :new , status: :unprocessable_entity
    end
  end

  # return an edit form
  def edit 
  end

  # update the post with the given parameters
  def update
    if @post.update(post_params)
      redirect_to @post , notice: "Post updated successfully."
    else
      render :edit , status: :unprocessable_entity
    end
  end

  # delete the post with the given id
  def destroy
    @post.destroy
    redirect_to posts_path , notice: "Post deleted successfully."
  end


  private 

  # helper method to extract the post parameters
  def post_params
    params.expect(post: [:title, :content])
  end 

  # helper method to set the post instance variable for the given id
  def set_post
    @post = Post.find(params[:id])
  end

end
