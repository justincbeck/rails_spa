class PostsController < ApplicationController
  before_action :set_post, only: %i[ edit update destroy ]

  include TurboHelper
  include Turbo::FramesHelper
  include TurboStreamable

  # GET /posts or /posts.json
  def index
    @posts = Post.all
  end

  # GET /posts/1/edit
  def edit
  end

  # POST /posts or /posts.json
  def create
    @post = Post.new(post_params)

    if @post.save
      respond_with_turbo_stream(
        turbo_stream.append("posts", PostComponent.new(@post)),
        turbo_stream.replace("new_post", NewPostFormComponent.new)
      )
    else
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /posts/1 or /posts/1.json
  def update
    if @post.update(post_params)
      respond_with_turbo_stream(
        turbo_stream.replace("current_post_#{@post.id}", PostComponent.new(@post))
      )
    else
      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /posts/1 or /posts/1.json
  def destroy
    if @post.destroy!
      respond_with_turbo_stream(
        turbo_stream.remove("current_post_#{@post.id}"),
      )
    else
      respond_to do |format|
        format.html { render :index, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_post
      @post = Post.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def post_params
      params.expect(post: [ :title, :body ])
    end
end
