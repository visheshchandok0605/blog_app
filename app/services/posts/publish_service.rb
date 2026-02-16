module Posts
  class PublishService
    def initialize(post)
      @post = post
    end

    def call
      @post.update(published: true)
    end
  end
end
