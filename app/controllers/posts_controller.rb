class PostsController < ApplicationController
  # your code goes here

  # Get /posts
  def index
    @posts = Post.all
  end

  # Get /posts/:id
  def show
    @post = Post.find(params[:id])
  end

  # Get /posts/new
  def new
    @post = Post.new
  end

  # Post /posts
  def create
    @post = Post.new(post_params)
    if @post.save
      redirect_to @post
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Get /posts/:id/edit
  def edit
    @post = Post.find(params[:id])
  end

  # Patch /posts/:id
  def update
    @post = Post.find(params[:id])
    if @post.update(post_params)
      redirect_to @post
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Delete /posts/:id
  def destroy
    @post = Post.find(params[:id])
    @post.destroy
    redirect_to posts_path, status: :see_other
  end

  private

  def post_params
    params.require(:post).permit(:title, :content)
  end
end
