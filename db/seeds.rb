# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

10.times do
  post = Post.create!(
    title: Faker::Lorem.sentence,
    heading: Faker::Lorem.paragraphs(number: 5).join("\n\n"),
    published: [true, false].sample
  )

  if post.published?
    rand(1..5).times do
      post.comments.create!(context: Faker::Lorem.sentence)
    end
  end
end

