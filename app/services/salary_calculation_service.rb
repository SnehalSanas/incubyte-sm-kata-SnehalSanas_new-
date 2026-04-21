# app/services/salary_calculation_service.rb

class SalaryCalculationService
  def self.call(employee)
    gross = employee.salary.to_f

    deduction_rate = case employee.country.downcase
    when "india"
      0.10
    when "united states"
      0.12
    else
      0.0
    end

    deduction = (gross * deduction_rate).round(2)
    net = (gross - deduction).round(2)

    {
      employee_id: employee.id,
      gross_salary: gross,
      deduction: deduction,
      net_salary: net,
      country: employee.country
    }
  end
end
