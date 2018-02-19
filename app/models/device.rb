class Device < ApplicationRecord
  enum status: [ :good, :alerting, :bad ]

  belongs_to :network
  scope :with_uplink, -> { where.not(uplink: nil) }
end
