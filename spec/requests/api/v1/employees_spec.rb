require 'rails_helper'

RSpec.describe "Api::V1::Employees", type: :request do

  # ----------------------------
  # CREATE
  # ----------------------------
  describe "POST /api/v1/employees" do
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
      post "/api/v1/employees", params: { employee: { full_name: "" } }

      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  # ----------------------------
  # UPDATE
  # ----------------------------
  describe "PUT /api/v1/employees/:id" do
    let!(:employee) do
      FactoryBot.create(:employee,
        full_name: "Snehal Sanas",
        job_title: "Developer",
        country: "India",
        salary: 1000
      )
    end

    it "updates employee with valid data" do
      put "/api/v1/employees/#{employee.id}", params: {
        employee: { full_name: "Updated Name" }
      }

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json["full_name"]).to eq("Updated Name")
    end

    it "fails with invalid data" do
      put "/api/v1/employees/#{employee.id}", params: {
        employee: { full_name: "" }
      }

      expect(response).to have_http_status(:unprocessable_content)
    end

    it "returns 404 if employee not found" do
      put "/api/v1/employees/999", params: {
        employee: { full_name: "Test" }
      }

      expect(response).to have_http_status(:not_found)
    end
  end

  # ----------------------------
  # INDEX
  # ----------------------------
  describe "GET /api/v1/employees" do
    let!(:employees) { FactoryBot.create_list(:employee, 3) }

    it "returns all employees" do
      get "/api/v1/employees"

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)
      expect(json.size).to eq(3)
    end

    it "returns correct employee attributes" do
      employee = employees.first

      get "/api/v1/employees"
      json = JSON.parse(response.body)

      expect(json.first["full_name"]).to eq(employee.full_name)
      expect(json.first["job_title"]).to eq(employee.job_title)
      expect(json.first["country"]).to eq(employee.country)
      expect(json.first["salary"].to_i).to eq(employee.salary.to_i)
    end
  end

  # ----------------------------
  # SHOW
  # ----------------------------
  describe "GET /api/v1/employees/:id" do
    let!(:employee) { FactoryBot.create(:employee) }

    context "when employee exists" do
      it "returns the employee" do
        get "/api/v1/employees/#{employee.id}"

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json["id"]).to eq(employee.id)
        expect(json["full_name"]).to eq(employee.full_name)
        expect(json["job_title"]).to eq(employee.job_title)
        expect(json["country"]).to eq(employee.country)
        expect(json["salary"].to_i).to eq(employee.salary.to_i)
      end
    end

    context "when employee does not exist" do
      it "returns 404" do
        get "/api/v1/employees/9999"

        expect(response).to have_http_status(:not_found)
      end
    end
  end


  describe "DELETE /employees/:id" do
    let!(:employee) { FactoryBot.create(:employee) }

    it "soft deletes the employee" do
      delete "/api/v1/employees/#{employee.id}"
       expect(response).to have_http_status(:no_content)
       expect(Employee.active.find_by(id: employee.id)).to be_nil
       expect(Employee.unscoped.find(employee.id).deleted_at).not_to be_nil
    end
  end

end