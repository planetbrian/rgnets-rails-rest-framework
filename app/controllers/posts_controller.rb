class PostsController < ActionController::API
    before_action :set_post, only: %i[show update destroy]

    # lists all posts
    def index
        render json: Post.all
    end

    # lists a post
    def show
        render json: @post
    end

    # creates a new post given the parameters
    def create
        post = Post.new(post_params)
        if post.save
            render json: post,
                   status: :created
        else
            render json: { errors: post.errors.full_messages },
                   status: :unprocessable_entity
        end
    end

    # update an existing post given the parameters
    def update
        if @post.update(post_params)
            render json: @post
        else
            render json: { errors: @post.errors.full_messages }, 
                   status: :unprocessable_entity
        end
    end

    # destroy an existing post
    def destroy
        @post.destroy
        head :no_content
    end

    private

    # how to get an existing post
    def set_post
        @post = Post.find(params[:id])
    end

    # define what a posts needs to be valid
    def post_params
        params.require(:post).permit(:title, :body)
    end
end
