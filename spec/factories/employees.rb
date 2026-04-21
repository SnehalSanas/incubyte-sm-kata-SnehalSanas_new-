FactoryBot.define do
  factory :employee do
    full_name { "Test1" }
    job_title { "Software Engineer" }
    country   { "India" }
    salary    { 50000 }
  end
end
