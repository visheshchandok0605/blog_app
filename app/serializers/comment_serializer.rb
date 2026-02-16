class CommentSerializer < Blueprinter::Base
  identifier :id

  fields :context, :created_at, :updated_at
end
