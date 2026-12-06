class BakeDay < ApplicationRecord
  has_many :offerings, dependent: :destroy
  has_many :products, through: :offerings
  has_many :orders, dependent: :restrict_with_error

  validates :date, presence: true, uniqueness: true

  scope :upcoming, -> { where(open: true).where("date >= ?", Date.current).order(:date) }

  def accepting_orders?
    open? && date >= Date.current && (cutoff_at.nil? || cutoff_at > Time.current)
  end

  # Create an offering for every active product, using each product's default capacity
  def stock_menu!
    Product.active.find_each do |product|
      offerings.find_or_create_by!(product: product) do |offering|
        offering.capacity = product.default_capacity
      end
    end
  end
end
