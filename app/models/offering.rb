class Offering < ApplicationRecord
  belongs_to :bake_day
  belongs_to :product

  validates :capacity, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :product_id, uniqueness: { scope: :bake_day_id }

  def ordered_quantity
    OrderItem.joins(:order)
              .where(product_id: product_id, orders: { bake_day_id: bake_day_id })
              .where.not(orders: { status: Order.statuses[:cancelled] })
              .sum(:quantity)
  end

  def remaining
    [ capacity - ordered_quantity, 0 ].max
  end

  def sold_out?
    remaining.zero?
  end
end
