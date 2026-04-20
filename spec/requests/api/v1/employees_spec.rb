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

 
end
