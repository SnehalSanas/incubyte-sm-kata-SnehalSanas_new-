INCUBYTE SALARY MANAGEMENT KATA
===============================

OVERVIEW
--------
This project is a Ruby on Rails API-only application built as part of the Incubyte engineering assessment.

It implements:
- Employee management (CRUD)
- Salary calculation with country-based deductions
- Salary metrics (aggregation APIs)

The project strictly follows Test-Driven Development (TDD) and demonstrates production-ready engineering practices.

------------------------------------------------------------

TECH STACK
----------
Language: Ruby 3.x
Framework: Ruby on Rails 7 (API mode)
Database: SQLite
Testing: RSpec (TDD approach)
CI/CD: GitHub Actions
Code Quality: RuboCop, Brakeman, Bundler Audit

------------------------------------------------------------

ARCHITECTURE
------------
- Controllers → API layer (request/response handling)
- Services → Business logic (salary calculations, metrics)
- Models → Data layer (ActiveRecord)
- Specs → TDD-driven test coverage

------------------------------------------------------------

SETUP INSTRUCTIONS
------------------
bundle install
rails db:setup
rails db:migrate
rails server -b 0.0.0.0

------------------------------------------------------------

RUN TESTS (TDD)
--------------
bundle exec rspec


------------------------------------------------------------

CI PIPELINE
-----------
Runs on every push:

- RSpec tests
- RuboCop
- Brakeman
- Bundler Audit

Commands:
bundle exec rubocop
bundle exec brakeman --no-pager
bundle exec bundler-audit
bundle exec rspec

------------------------------------------------------------

API ENDPOINTS
-------------

EMPLOYEE CRUD

Create Employee:
curl -X POST http://localhost:3000/api/v1/employees \
-H "Content-Type: application/json" \
-d '{
  "employee": {
    "full_name": "John Doe",
    "job_title": "Engineer",
    "country": "India",
    "salary": 1000
  }
}'

Update Employee:
curl -X PUT http://localhost:3000/api/v1/employees/1 \
-H "Content-Type: application/json" \
-d '{
  "employee": {
    "full_name": "Updated Name"
  }
}'

Get All:
curl http://localhost:3000/api/v1/employees

Get By ID:
curl http://localhost:3000/api/v1/employees/1

Delete:
curl -X DELETE http://localhost:3000/api/v1/employees/1

------------------------------------------------------------

SALARY CALCULATION
------------------
Rules:
- India → 10% TDS
- United States → 12% TDS
- Others → 0%

curl -X GET http://localhost:3000/api/v1/employees/1/salary_calculation

------------------------------------------------------------

SALARY METRICS
--------------

By Country:
curl "http://localhost:3000/api/v1/employees/salary_by_country?country=India"

By Job Title:
curl "http://localhost:3000/api/v1/employees/salary_by_job_title?job_title=Engineer"

------------------------------------------------------------

Covers:
- CRUD operations
- Salary logic
- Metrics endpoints
- Edge cases

------------------------------------------------------------

AI USAGE
--------
AI was used for:
- Rails API scaffolding
- RSpec test generation
- Salary logic design
- README drafting
- cURL examples

All outputs were manually reviewed and validated.

------------------------------------------------------------

NOTES FOR REVIEWERS
-------------------
- Fully TDD-driven development
- CI ensures quality and security checks
- Clean separation of concerns (controllers/services/models)
