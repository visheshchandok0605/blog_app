class Comment < ApplicationRecord
  belongs_to :post

  validates :context, presence: true
  validate :post_must_be_published

  private

  def post_must_be_published
    unless post&.published?
      errors.add(:post, "must be published to add comments")
    end
  end
end