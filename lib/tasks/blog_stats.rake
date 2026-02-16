namespace :db do
  desc "Print published and unpublished blog counts"
  task blog_stats: :environment do
    published_count = Post.published.count
    unpublished_count = Post.where(published: false).count
    puts "Published Blogs: #{published_count}"
    puts "Unpublished Blogs: #{unpublished_count}"
  end
end
