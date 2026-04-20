module Api
  module V1
    class EmployeesController < ApplicationController
      def create
        employee = Employee.new(employee_params)

        if employee.save
          render json: employee, status: :created
        else
          render json: { errors: employee.errors.full_messages }, status: :unprocessable_content
        end
      end

      def update
        if employee.nil?
            render json: { error: "Employee not found" }, status: :not_found
        elsif employee.update(employee_params)
            render json: employee, status: :ok
        else
            render json: { errors: employee.errors.full_messages }, status: :unprocessable_content
        end
      end

      private

      def employee
        employee = Employee.find_by(id: params[:id])
      end  

      def employee_params
        params.require(:employee).permit(
          :full_name,
          :job_title,
          :country,
          :salary
        )
      end
    end
  end
end