class Employee < ApplicationRecord
    validates :full_name, :job_title, :country, :salary, presence: true

    validates :salary,
            numericality: {
              greater_than: 0
            }

    scope :active, -> { where(deleted_at: nil) }

    COUNTRY_ALIASES = {
      "india" => "India",
      "unitedstates" => "United States",
      "united states" => "United States",
      "usa" => "United States",
      "us" => "United States"
    }.freeze

   before_validation :normalize_fields  

  def self.normalize_country(value)
    return if value.blank?

    key = value.strip.downcase.gsub(/\s+/, "")
    COUNTRY_ALIASES[key] || value.strip.downcase
  end

  def self.normalize_job_title(value)
    value&.strip&.squish&.downcase
  end

  
  private

  def normalize_fields
    self.country   = self.class.normalize_country(country)
    self.job_title = self.class.normalize_job_title(job_title)
  end

end
