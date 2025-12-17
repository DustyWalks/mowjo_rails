class Customer < ApplicationRecord
  has_many :subscriptions, dependent: :destroy
  has_many :service_logs, dependent: :destroy
  
  scope :active, -> { where(sub_status: 'active') }
  
  # Geocoding
  geocoded_by :address
  after_validation :geocode, if: :will_save_change_to_address?
end
