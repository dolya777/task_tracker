FactoryBot.define do
  factory :task do
    title { "My Task" }
    description { "Do something" }
    completed { false }
    project { nil }

    trait :with_project do
      association :project
    end
  end
end


