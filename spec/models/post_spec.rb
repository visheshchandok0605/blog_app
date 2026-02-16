require 'rails_helper'

RSpec.describe Post, type: :model do
  it "is valid with a title" do
    post = build(:post)
    expect(post).to be_valid
  end

  it "is invalid without a title" do
    post = build(:post, title: nil)
    expect(post).to_not be_valid
  end

  describe "scopes" do
    it "returns only published posts" do
      published_post = create(:post, :published)
      unpublished_post = create(:post, published: false)

      expect(Post.published).to include(published_post)
      expect(Post.published).to_not include(unpublished_post)
    end
  end
end
