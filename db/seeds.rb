# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

network1 = Network.create(label: "SF office")

device_1 = SwitchDevice.create(label: "5th floor Switch", status: "good", mac: "00:00:00:00:00:01", network: network1)
device_2 = SwitchDevice.create(label: "4th floor Switch", status: "good", mac: "00:00:00:00:00:02", network: network1)
device_3 = SwitchDevice.create(label: "3rd floor Switch", status: "bad", mac: "00:00:00:00:00:03", network: network1)
device_4 = WirelessDevice.create(label: "5th floor AP", status: "good", mac: "00:00:00:00:00:04", network: network1)
device_5 = WirelessDevice.create(label: "4th floor AP", status: "good", mac: "00:00:00:00:00:05", network: network1)
device_6 = CameraDevice.create(label: "Entrance camera", status: "good", mac: "00:00:00:00:00:06", network: network1)
device_7 = PhoneDevice.create(label: "Welcome desk phone", status: "bad", mac: "00:00:00:00:00:07", network: network1)
device_8 = WirelessDevice.create(label: "3rd floor AP", status: "alerting", mac: "00:00:00:00:00:08", network: network1)

LldpDataUnit.create(network: network1, device: device_1, mac: device_2.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network1, device: device_1, mac: device_5.mac, lldp_json: {label: "two"})
LldpDataUnit.create(network: network1, device: device_2, mac: device_4.mac, lldp_json: {label: "three"})
LldpDataUnit.create(network: network1, device: device_2, mac: device_6.mac, lldp_json: {label: "four"})
LldpDataUnit.create(network: network1, device: device_3, mac: device_7.mac, lldp_json: {label: "five"})
LldpDataUnit.create(network: network1, device: device_3, mac: device_8.mac, lldp_json: {label: "six"})
LldpDataUnit.create(network: network1, device: device_1, mac: device_3.mac, lldp_json: {label: "seven"})


network2 = Network.create(label: "London office")
device_1 = WiredDevice.create(label: "Core 1 Router", status: "good", mac: "00:00:00:00:01:01", uplink: "10.1.1.1", network: network2)
device_2 = WiredDevice.create(label: "Core 2 Router", status: "good", mac: "00:00:00:00:01:02", uplink: "10.1.1.1", network: network2)
device_3 = SwitchDevice.create(label: "5th floor Switch", status: "good", mac: "00:00:00:00:01:03", network: network2)
device_4 = SwitchDevice.create(label: "4th floor Switch", status: "good", mac: "00:00:00:00:01:04", network: network2)
device_5 = SwitchDevice.create(label: "3rd floor Switch", status: "good", mac: "00:00:00:00:01:05", network: network2)
device_6 = WirelessDevice.create(label: "5th floor AP", status: "good", mac: "00:00:00:00:01:06", network: network2)
device_7 = CameraDevice.create(label: "Entrance camera", status: "good", mac: "00:00:00:00:01:07", network: network2)
device_8 = PhoneDevice.create(label: "Welcome desk phone", status: "bad", mac: "00:00:00:00:01:08", network: network2)
device_9 = PhoneDevice.create(label: "CEO phone", status: "good", mac: "00:00:00:00:01:09", network: network2)

LldpDataUnit.create(network: network2, device: device_1, mac: device_3.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_1, mac: device_4.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_1, mac: device_5.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_2, mac: device_3.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_2, mac: device_4.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_2, mac: device_5.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_5, mac: device_6.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_5, mac: device_7.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_5, mac: device_8.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_3, mac: device_5.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_4, mac: device_5.mac, lldp_json: {label: "one"})
LldpDataUnit.create(network: network2, device: device_4, mac: "FF:00:00:00:00:01", lldp_json: {label: "non-meraki"})
LldpDataUnit.create(network: network2, device: device_4, mac: "FF:00:00:00:00:02", lldp_json: {label: "non-meraki"})
# LldpDataUnit.create(network: network2, device: device_9, mac: "FF:00:00:00:00:02", lldp_json: {label: "one"})
