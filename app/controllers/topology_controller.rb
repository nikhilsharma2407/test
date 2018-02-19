class TopologyController < ApplicationController
  before_action :setup_network

  def index
    devices = @network.searched_devices(search: params[:search]).map do |device|
      {
        id: device.id,
        label: device.label,
        type: device.type,
        status: device.status,
      }
    end

    non_network_lldp = @network.non_network_lldp.map do |lldp_data_unit|
      {
        id: "L#{lldp_data_unit.id}",
        label: lldp_data_unit.lldp_json["label"],
        type: "NonMerakiDevice",
      }
    end

    uplinks = @network.uplinks.map do |uplink|
      {
        id: "U:#{uplink}",
        label: uplink,
        type: "WanUplin",
      }
    end

    uplink_edges = []
    uplinks = @network.uplinks
    @network.searched_devices(search: params[:search]).each do |device|
      if (uplinks.include?(device.uplink))
        uplink_edges << {
          source: device.id,
          target: "U:#{device.uplink}",
          label: device.uplink,
        }
      end
    end

    network_lldp_edges = @network.network_lldp.map do |lldp_data_unit|
      {
        source: lldp_data_unit.device.id,
        target: lldp_data_unit.sender.id,
        label: lldp_data_unit.lldp_json["label"],
      }
    end

    non_network_lldp_edges = @network.non_network_lldp.map do |lldp_data_unit|
      {
        source: lldp_data_unit.device.id,
        target: "L#{lldp_data_unit.id}",
        label: lldp_data_unit.lldp_json["label"],
      }
    end

    @edges = (uplink_edges + network_lldp_edges + non_network_lldp_edges).to_json
    @nodes = (devices + non_network_lldp + uplinks).to_json
  end

  def nodes
    devices = @network.searched_devices(search: params[:search]).map do |device|
      {
        id: device.id,
        label: device.label,
        type: device.type,
        status: device.status,
      }
    end

    non_network_lldp = @network.non_network_lldp.map do |lldp_data_unit|
      {
        id: "L#{lldp_data_unit.id}",
        label: lldp_data_unit.lldp_json["label"],
        type: "NonMerakiDevice",
      }
    end

    uplinks = @network.uplinks.map do |uplink|
      {
        id: "U:#{uplink}",
        label: uplink,
        type: "WanUplin",
      }
    end

    respond_to do |format|
      format.json {
        render json: {
          nodes: devices + non_network_lldp + uplinks
        }
      }
    end
  end

  def edges
    uplink_edges = []
    uplinks = @network.uplinks
    @network.searched_devices(search: params[:search]).each do |device|
      if (uplinks.include?(device.uplink))
        uplink_edges << {
          source: device.id,
          target: "U:#{device.uplink}",
          label: device.uplink,
        }
      end
    end

    network_lldp_edges = @network.network_lldp.map do |lldp_data_unit|
      {
        source: lldp_data_unit.device.id,
        target: lldp_data_unit.sender.id,
        label: lldp_data_unit.lldp_json["label"],
      }
    end

    non_network_lldp_edges = @network.non_network_lldp.map do |lldp_data_unit|
      {
        source: lldp_data_unit.device.id,
        target: "L#{lldp_data_unit.id}",
        label: lldp_data_unit.lldp_json["label"],
      }
    end

    respond_to do |format|
      format.json {
        render json: {
          edges: uplink_edges + network_lldp_edges + non_network_lldp_edges
        }
      }
    end
  end

  private

  def setup_network
    @network = Network.find_by!(id: params[:_network_id])
  end
end
