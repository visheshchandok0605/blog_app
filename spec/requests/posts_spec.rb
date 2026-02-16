require 'rails_helper'

RSpec.describe "Posts", type: :request do
  describe "GET /posts" do
    it "renders the index template" do
      get posts_path
      expect(response).to have_http_status(200)
    end
  end

  describe "GET /posts/published" do
    it "renders the index template with published posts" do
      get published_posts_path
      expect(response).to have_http_status(200)
    end
  end
end
