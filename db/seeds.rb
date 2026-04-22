# db/seeds.rb
return if Rails.env.test?

puts "Seeding employees..."

Employee.destroy_all

employees = [
  {
    full_name: "Alice Johnson",
    job_title: "Engineer",
    country: "India",
    salary: 100_000
  },
  {
    full_name: "Bob Smith",
    job_title: "Engineer",
    country: "United States",
    salary: 120_000
  },
  {
    full_name: "Charlie Brown",
    job_title: "Manager",
    country: "India",
    salary: 150_000
  },
  {
    full_name: "Diana Prince",
    job_title: "Manager",
    country: "Germany",
    salary: 180_000
  },
  {
    full_name: "Ethan Hunt",
    job_title: "Engineer",
    country: "United States",
    salary: 110_000
  }
]

employees.each do |emp|
  Employee.create!(emp)
end

puts "Seeded #{Employee.count} employees successfully."
