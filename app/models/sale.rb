class Sale < ApplicationRecord
  belongs_to :product
  validates :date, :total, :quantity, presence: true
  validates :total, numericality: { greater_than: 0 }
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
end