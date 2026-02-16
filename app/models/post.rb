class Post < ApplicationRecord
  has_many :comments, dependent: :destroy

  scope :published, -> { where(published: true) }
  
  before_validation :set_default_published, on: :create
  
  validates :title, presence: true
  validates :published, inclusion: { in: [ true, false ] }

  private

  def set_default_published
    self.published = false if published.nil?
  end
end
