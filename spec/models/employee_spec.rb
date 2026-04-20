require 'rails_helper'

# check emaployee table attributes are valid
require "rails_helper"

RSpec.describe Employee, type: :model do
  describe "validations" do
    it "is valid with all attributes" do
      employee = Employee.new(
        full_name: "Snehal Sanas",
        job_title: "Developer",
        country: "India",
        salary: 1000
      )

      expect(employee).to be_valid
    end

    it "is invalid without a full_name" do
      employee = Employee.new(
        job_title: "Developer",
        country: "India",
        salary: 1000
      )

      expect(employee).not_to be_valid
      expect(employee.errors[:full_name]).to include("can't be blank")
    end

    it "is invalid without a job_title" do
      employee = Employee.new(
        full_name: "Snehal Sanas",
        country: "India",
        salary: 1000
      )

      expect(employee).not_to be_valid
      expect(employee.errors[:job_title]).to include("can't be blank")
    end

    it "is invalid without a country" do
      employee = Employee.new(
        full_name: "Snehal Sanas",
        job_title: "Developer",
        salary: 1000
      )

      expect(employee).not_to be_valid
      expect(employee.errors[:country]).to include("can't be blank")
    end

    it "is invalid without a salary" do
      employee = Employee.new(
        full_name: "Snehal Sanas",
        job_title: "Developer",
        country: "India"
      )

      expect(employee).not_to be_valid
      expect(employee.errors[:salary]).to include("can't be blank")
    end
  end
end
