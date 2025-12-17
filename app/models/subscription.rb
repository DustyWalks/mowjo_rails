class Subscription < ApplicationRecord
  belongs_to :customer
  scope :active, -> { where(status: 'active') }
end
