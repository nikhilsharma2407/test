class LldpDataUnit < ApplicationRecord
  serialize :lldp_json, JSON

  belongs_to :network
  belongs_to :device
  has_one :sender, class_name: "Device", primary_key: :mac, foreign_key: :mac
end
