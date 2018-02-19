class Network < ApplicationRecord
  has_many :devices
  has_many :lldp_data_units

  def searched_devices(opts={})
    search = opts[:search]
    query = self.devices
    query = query.where("lower(label) LIKE lower('%#{search}%')") if search.present?
    query.joins("INNER JOIN lldp_data_units l ON l.device_id = devices.id OR l.mac = devices.mac").distinct
  end

  def network_lldp
    self.lldp_data_units.joins("LEFT JOIN devices d ON lldp_data_units.mac = d.mac").where("d.id IS NOT NULL AND d.network_id = #{self.id}")
  end

  def non_network_lldp
    self.lldp_data_units.joins("LEFT JOIN devices d ON lldp_data_units.mac = d.mac").where("d.id IS NULL OR d.network_id != #{self.id}")
  end

  def uplinks
    self.devices.with_uplink.joins("LEFT JOIN devices d2 ON d2.ip = devices.uplink").where("d2.network_id != #{self.id} OR d2.id IS NULL").pluck("DISTINCT(devices.uplink)")
  end
end
