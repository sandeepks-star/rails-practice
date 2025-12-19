class Event < ApplicationRecord
  validates :end_date, comparison: {greater_than: :start_date, message: "The end date should be greater than start date" }
end
