module Api
  module V1
    class EmployeesController < ApplicationController
      before_action :set_employee, only: %i[show update destroy salary_calculation]


      def index
        render json: Employee.active, status: :ok
      end


      def show
        render json: @employee, status: :ok
      end


      def create
        employee = Employee.new(employee_params)
        if employee.save
          render json: employee, status: :created
        else
          render json: { errors: employee.errors.full_messages },
                 status: :unprocessable_content
        end
      end


      def update
        if @employee.update(employee_params)
          render json: @employee, status: :ok
        else
          render json: { errors: @employee.errors.full_messages },
                 status: :unprocessable_content
        end
      end

      # DELETE /employees/:id (soft delete)
      def destroy
        @employee.update(deleted_at: Time.current)
        head :no_content
      end

      def salary_by_country
        result = SalaryMetricsService.by_country(params[:country])
        render json: result, status: :ok
      end

      def salary_by_job_title
        result = SalaryMetricsService.by_job_title(params[:job_title])
        render json: result, status: :ok
      end

      def salary_calculation
        return render json: { error: "Employee not found" }, status: :not_found unless @employee
        result = SalaryCalculationService.call(@employee)
        render json: result, status: :ok
      end

      private

      def set_employee
        @employee = Employee.active.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Employee not found" }, status: :not_found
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
