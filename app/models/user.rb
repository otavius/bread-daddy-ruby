class User < ApplicationRecord
  validates :name, presence: true
  validates :password, length: { minimum: 8 }, allow_nil: true
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :orders, dependent: :restrict_with_error

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  generates_token_for :email_verification, expires_in: 24.hours do
    email_address
  end

  def verified?
    verified_at.present?
  end

  def verify!
    update!(verified_at: Time.current)
  end
end
