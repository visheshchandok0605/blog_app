class PostSerializer < Blueprinter::Base
  identifier :id

  fields :title, :heading, :published, :created_at, :updated_at

  association :comments, blueprint: CommentSerializer
end
