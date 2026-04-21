**Salary KATA**

Prerequisite
Git (https://www.atlassian.com/git/tutorials/install-git)
Developed using **GitHub Codespaces**.

**Tech Stack**
- Language: Ruby (3.*)
- Framework: Ruby on Rails (API mode) (rails 7.*)
- Database: SQLite
- Testing: RSpec (TDD approach)
- CI: GitHub Actions
- Development Environment: GitHub Codespaces


**Steps to Follow**

-install GEM
bundle install
-Create and migrate database:
rails db:setup
-OR if already exists:
rails db:migrate
-Run rails
rails s -b 0.0.0.0
-Seed data
bundle exec rails db:seed


**Testing Strategy (TDD)**

The project strictly follows Test-Driven Development (TDD):

Run

bundle exec rspec

**AI Usage **

Where AI was used:

Generating initial Rails API structure

Writing RSpec test cases (CRUD, salary logic, metrics)

Designing salary deduction rules implementation

Drafting README structure

Generating sample cURL commands


**CI**

All quality, security, and test checks are enforced via CI and must pass before merging.
bundle exec rubocop
bundle exec brakeman --no-pager
bundle exec bundler-audit
bundle exec rspec

**curl**

**1. Employee CRUD**
    
    1.1 Create employee
    
    
    curl -X POST http://localhost:3000/api/v1/employees \
    -H "Content-Type: application/json" \
    -d '{
        "employee": {
        "full_name": "Snehal Sanas",
        "job_title": "Developer",
        "country": "India",
        "salary": 1000
        }
    }'

   1.2 Update Employee
   
    
    curl -X PUT http://localhost:3000/api/v1/employees/1 \
    -H "Content-Type: application/json" \
    -d '{
    "employee": {
    "full_name": "Updated Name"
    }
    }'

    1.3 INDEX
    
    curl http://localhost:3000/api/v1/employees
    
    1.4 SHOW
   
    curl http://localhost:3000/api/v1/employees/1
    
    1.5 delete

    curl -X DELETE http://localhost:3000/api/v1/employees/1



**2. Salary calculation**
   
    curl -X GET "http://localhost:3000/api/v1/employees/1/salary_calculation"  


**4. Salary Metrics Endpoint**

    3.1 salary_by_country
   
        curl "http://localhost:3000/api/v1/employees/salary_by_country?country=United%20States"

    3.2 salary_by_job_title
   
        curl "http://localhost:3000/api/v1/employees/salary_by_job_title?job_title=engineer"
