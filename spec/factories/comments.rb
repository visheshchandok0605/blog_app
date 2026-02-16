FactoryBot.define do
  factory :comment do
    association :post, :published
    context { Faker::Lorem.sentence }
  end
end
