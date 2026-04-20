require 'rails_helper'

RSpec.describe "Api::V1::Employees", type: :request do

  # ----------------------------
  # CREATE
  # ----------------------------
  describe "POST /employees" do
    it "creates employee with valid data" do
      post "/api/v1/employees", params: {
        employee: {
          full_name: "Snehal Sanas",
          job_title: "Developer",
          country: "India",
          salary: 1000
        }
      }

      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json["full_name"]).to eq("Snehal Sanas")
    end

    it "fails with invalid data" do
      post "/api/v1/employees", params: { employee: { name: "" } }

      expect(response).to have_http_status(:unprocessable_content)
    end
  end


# ----------------------------
# UPDATE
# ----------------------------
describe "PUT /api/v1/employees/:id" do
  let!(:employee) do
    Employee.create!(
      full_name: "Snehal Sanas",
      job_title: "Developer",
      country: "India",
      salary: 1000
    )
  end

  it "updates employee with valid data" do
    put "/api/v1/employees/#{employee.id}", params: {
      employee: {
        full_name: "Updated Name"
      }
    }

    expect(response).to have_http_status(:ok)

    json = JSON.parse(response.body)
    expect(json["full_name"]).to eq("Updated Name")
  end

  it "fails with invalid data" do
    put "/api/v1/employees/#{employee.id}", params: {
      employee: {
        full_name: ""
      }
    }

    expect(response).to have_http_status(:unprocessable_content)
  end

  it "returns 404 if employee not found" do
    put "/api/v1/employees/999", params: {
      employee: {
        full_name: "Test"
      }
    }

    expect(response).to have_http_status(:not_found)
  end
end

 
end
