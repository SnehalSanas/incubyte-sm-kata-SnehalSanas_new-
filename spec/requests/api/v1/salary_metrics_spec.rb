require 'rails_helper'

RSpec.describe "Salary Metrics", type: :request do
  let!(:india_emp1) do
    FactoryBot.create(:employee, country: "India", job_title: "Engineer", salary: 1000)
  end

  let!(:india_emp2) do
    FactoryBot.create(:employee, country: "India", job_title: "Engineer", salary: 2000)
  end

  let!(:us_emp) do
    FactoryBot.create(:employee, country: "United States", job_title: "Manager", salary: 3000)
  end

  describe "GET /api/v1/employees/salary_by_country" do
    context "when data exists" do
      it "returns min, max and avg salary" do
        get "/api/v1/employees/salary_by_country", params: { country: "India" }

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)

        expect(json).to include(
          "country" => "India",
          "min_salary" => 1000,
          "max_salary" => 2000,
          "avg_salary" => 1500.0
        )
      end

      it "handles lowercase country input" do
        get "/api/v1/employees/salary_by_country", params: { country: "india" }
        json = JSON.parse(response.body)
        expect(json["country"]).to eq("India")
       end

     it "handles usa alias" do
        get "/api/v1/employees/salary_by_country", params: { country: "usa" }
        json = JSON.parse(response.body)
        expect(json["country"]).to eq("United States")
     end
    end

    context "when no data exists" do
      it "returns message" do
        get "/api/v1/employees/salary_by_country", params: { country: "Germany" }

        json = JSON.parse(response.body)

        expect(json).to eq({ "message" => "No data found" })
      end
    end

  end

  describe "GET /api/v1/employees/salary_by_job_title" do
    context "when data exists" do
      it "returns avg salary" do
        get "/api/v1/employees/salary_by_job_title", params: { job_title: "Engineer" }

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)

        expect(json).to include(
          "job_title" => "Engineer",
          "avg_salary" => 1500.0
        )
      end

      it "handles lowercase job title" do
        get "/api/v1/employees/salary_by_job_title", params: { job_title: "engineer" }
        json = JSON.parse(response.body)
        expect(json["job_title"]).to eq("Engineer")
      end
    end

    context "when no data exists" do
      it "returns message" do
        get "/api/v1/employees/salary_by_job_title", params: { job_title: "Designer" }

        json = JSON.parse(response.body)

        expect(json).to eq({ "message" => "No data found" })
      end
    end
  end
end