Rails.application.routes.draw do
  get 'networks/:_network_id/topology', to: "topology#index"
  get 'networks/:_network_id/topology/nodes', to: "topology#nodes"
  get 'networks/:_network_id/topology/edges', to: "topology#edges"

  root 'welcome#index'
end
