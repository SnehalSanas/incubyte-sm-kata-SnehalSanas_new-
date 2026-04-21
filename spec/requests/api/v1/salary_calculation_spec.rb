require "rails_helper"

RSpec.describe "Salary Calculation API", type: :request do
  it "calculates 10% TDS for India" do
    employee = FactoryBot.create(:employee, country: "india", salary: 10000)

    get "/api/v1/employees/#{employee.id}/salary_calculation"
    expect(response).to have_http_status(:ok)
    json = JSON.parse(response.body)
    expect(json["deduction"]).to eq(1000.0)
    expect(json["net_salary"]).to eq(9000.0)
  end

  it "calculates 12% TDS for United States" do
    employee = FactoryBot.create(:employee, country: "united states", salary: 10000)

    get "/api/v1/employees/#{employee.id}/salary_calculation"
    expect(response).to have_http_status(:ok)
    json = JSON.parse(response.body)
    expect(json["deduction"]).to eq(1200.0)
    expect(json["net_salary"]).to eq(8800.0)
  end

  it "returns no deduction for other countries" do
    employee = FactoryBot.create(:employee, country: "germany", salary: 10000)

    get "/api/v1/employees/#{employee.id}/salary_calculation"
    expect(response).to have_http_status(:ok)
    json = JSON.parse(response.body)
    expect(json["deduction"]).to eq(0.0)
    expect(json["net_salary"]).to eq(10000.0)
  end

  it "returns 404 for invalid employee" do
    get "/api/v1/employees/999/salary_calculation"

    expect(response).to have_http_status(:not_found)
  end
end
