# app/services/salary_metrics_service.rb

class SalaryMetricsService
  def self.by_country(country)
    return { message: "No data found" } if country.blank?

    normalized = Employee.normalize_country(country)
    employees = Employee.active.where(country: normalized)
    return { message: "No data found" } if employees.empty?

    {
      country: normalized.titleize,
      min_salary: employees.minimum(:salary).to_f.round(2),
      max_salary: employees.maximum(:salary).to_f.round(2),
      avg_salary: employees.average(:salary).to_f.round(2)
    }
  end

  def self.by_job_title(job_title)
    return { message: "No data found" } if job_title.blank?

    normalized = Employee.normalize_job_title(job_title)

    employees = Employee.active.where(job_title: normalized)
    return { message: "No data found" } if employees.empty?

    {
      job_title: normalized.titleize,
      avg_salary: employees.average(:salary).to_f.round(2)
    }
  end
end
