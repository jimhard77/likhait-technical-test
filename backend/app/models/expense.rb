class Expense < ApplicationRecord
  belongs_to :category

  validates :date, comparison: { less_than_or_equal_to: :today, message: "cannot be in the future" }
  validates :date, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0, message: "must be greater than 0" }
  validates :description, presence: true
end
