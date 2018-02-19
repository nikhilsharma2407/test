class WelcomeController < ApplicationController
  def index
    @network = Network.first
    redirect_to controller: :topology, _network_id: @network.id
  end
end
