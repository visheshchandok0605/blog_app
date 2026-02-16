require 'rails_helper'

RSpec.describe Comment, type: :model do
  it "is valid with content and a published post" do
    comment = build(:comment)
    expect(comment).to be_valid
  end

  it "is invalid without content" do
    comment = build(:comment, context: nil)
    expect(comment).to_not be_valid
  end

  it "is invalid if the post is not published" do
    unpublished_post = create(:post, published: false)
    comment = build(:comment, post: unpublished_post)
    expect(comment).to_not be_valid
  end
end
