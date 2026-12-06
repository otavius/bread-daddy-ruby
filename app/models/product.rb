class Product < ApplicationRecord
  validates :name, presence: true
  validates :price_cents, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  has_many :offerings, dependent: :restrict_with_error

  scope :active, -> { where(active: true) }

  def price
    price_cents.to_d / 100.0
  end

  def price=(dollars)
    self.price_cents = (dollars.to_d * 100).round
  end
end
