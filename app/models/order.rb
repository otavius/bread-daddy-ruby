class Order < ApplicationRecord
  belongs_to :user
  belongs_to :bake_day
  has_many :order_items, dependent: :destroy

  enum :status, { pending: 0, confirmed: 1, ready: 2, picked_up: 3, cancelled: 4 }

  def total_cents
    order_items.sum { |item| item.quantity * item.unit_price_cents }
  end

  def total
    total_cents.to_d / 100
  end
end
