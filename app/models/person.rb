class Person < ApplicationRecord
  has_many :bookings, dependent: :destroy
  
  validates :full_name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone, presence: true
end
