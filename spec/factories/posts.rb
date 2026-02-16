FactoryBot.define do
  factory :post do
    title { Faker::Lorem.sentence }
    heading { Faker::Lorem.paragraphs(number: 3).join("\n\n") }
    published { false }

    trait :published do
      published { true }
    end
  end
end
